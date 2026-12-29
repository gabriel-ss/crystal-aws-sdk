require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PinpointSMSVoiceV2
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("PinpointSMSVoiceV2", "sms-voice", "1.0", config, sdk_id: "Pinpoint SMS Voice V2")
    end

    private RETRYABLE_ERRORS_ASSOCIATEORIGINATIONIDENTITY                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEORIGINATIONIDENTITY                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEPROTECTCONFIGURATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEPROTECTCONFIGURATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CARRIERLOOKUP                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CARRIERLOOKUP                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONFIGURATIONSET                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONFIGURATIONSET                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEVENTDESTINATION                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEVENTDESTINATION                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATENOTIFYCONFIGURATION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATENOTIFYCONFIGURATION                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEOPTOUTLIST                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEOPTOUTLIST                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPOOL                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPOOL                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROTECTCONFIGURATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROTECTCONFIGURATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERCSAGENT                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERCSAGENT                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREGISTRATION                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREGISTRATION                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREGISTRATIONASSOCIATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREGISTRATIONASSOCIATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREGISTRATIONATTACHMENT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREGISTRATIONATTACHMENT                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREGISTRATIONVERSION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREGISTRATIONVERSION                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEVERIFIEDDESTINATIONNUMBER                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEVERIFIEDDESTINATIONNUMBER                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCOUNTDEFAULTPROTECTCONFIGURATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCOUNTDEFAULTPROTECTCONFIGURATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONFIGURATIONSET                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONFIGURATIONSET                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEFAULTMESSAGETYPE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDEFAULTMESSAGETYPE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEFAULTSENDERID                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDEFAULTSENDERID                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEVENTDESTINATION                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEVENTDESTINATION                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEKEYWORD                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEKEYWORD                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMEDIAMESSAGESPENDLIMITOVERRIDE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMEDIAMESSAGESPENDLIMITOVERRIDE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENOTIFYCONFIGURATION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENOTIFYCONFIGURATION                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENOTIFYMESSAGESPENDLIMITOVERRIDE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENOTIFYMESSAGESPENDLIMITOVERRIDE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEOPTEDOUTNUMBER                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEOPTEDOUTNUMBER                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEOPTOUTLIST                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEOPTOUTLIST                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPOOL                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPOOL                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROTECTCONFIGURATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROTECTCONFIGURATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERCSAGENT                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERCSAGENT                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERCSMESSAGESPENDLIMITOVERRIDE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERCSMESSAGESPENDLIMITOVERRIDE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREGISTRATION                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREGISTRATION                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREGISTRATIONATTACHMENT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREGISTRATIONATTACHMENT                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREGISTRATIONFIELDVALUE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREGISTRATIONFIELDVALUE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEXTMESSAGESPENDLIMITOVERRIDE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETEXTMESSAGESPENDLIMITOVERRIDE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVERIFIEDDESTINATIONNUMBER                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVERIFIEDDESTINATIONNUMBER                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVOICEMESSAGESPENDLIMITOVERRIDE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVOICEMESSAGESPENDLIMITOVERRIDE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEACCOUNTATTRIBUTES                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEACCOUNTATTRIBUTES                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEACCOUNTLIMITS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEACCOUNTLIMITS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBECONFIGURATIONSETS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBECONFIGURATIONSETS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEKEYWORDS                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEKEYWORDS                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBENOTIFYCONFIGURATIONS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBENOTIFYCONFIGURATIONS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBENOTIFYTEMPLATES                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBENOTIFYTEMPLATES                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEOPTEDOUTNUMBERS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEOPTEDOUTNUMBERS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEOPTOUTLISTS                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEOPTOUTLISTS                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEPHONENUMBERS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEPHONENUMBERS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEPOOLS                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEPOOLS                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEPROTECTCONFIGURATIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEPROTECTCONFIGURATIONS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBERCSAGENTCOUNTRYLAUNCHSTATUS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBERCSAGENTCOUNTRYLAUNCHSTATUS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBERCSAGENTS                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBERCSAGENTS                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONATTACHMENTS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONATTACHMENTS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONFIELDDEFINITIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONFIELDDEFINITIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONFIELDVALUES                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONFIELDVALUES                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONSECTIONDEFINITIONS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONSECTIONDEFINITIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONTYPEDEFINITIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONTYPEDEFINITIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEREGISTRATIONVERSIONS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEREGISTRATIONVERSIONS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBESENDERIDS                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBESENDERIDS                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBESPENDLIMITS                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBESPENDLIMITS                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEVERIFIEDDESTINATIONNUMBERS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEVERIFIEDDESTINATIONNUMBERS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEORIGINATIONIDENTITY                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEORIGINATIONIDENTITY                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEPROTECTCONFIGURATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEPROTECTCONFIGURATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISCARDREGISTRATIONVERSION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISCARDREGISTRATIONVERSION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROTECTCONFIGURATIONCOUNTRYRULESET            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROTECTCONFIGURATIONCOUNTRYRULESET           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAVAILABLEPHONENUMBERS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAVAILABLEPHONENUMBERS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFYCOUNTRIES                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNOTIFYCOUNTRIES                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOOLORIGINATIONIDENTITIES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOOLORIGINATIONIDENTITIES                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDES   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDES  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREGISTRATIONASSOCIATIONS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREGISTRATIONASSOCIATIONS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTKEYWORD                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTKEYWORD                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTMESSAGEFEEDBACK                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTMESSAGEFEEDBACK                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTOPTEDOUTNUMBER                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTOPTEDOUTNUMBER                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTREGISTRATIONFIELDVALUE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTREGISTRATIONFIELDVALUE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RELEASEPHONENUMBER                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RELEASEPHONENUMBER                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RELEASESENDERID                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RELEASESENDERID                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REQUESTPHONENUMBER                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REQUESTPHONENUMBER                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REQUESTSENDERID                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REQUESTSENDERID                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDDESTINATIONNUMBERVERIFICATIONCODE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDDESTINATIONNUMBERVERIFICATIONCODE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDMEDIAMESSAGE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDMEDIAMESSAGE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDNOTIFYTEXTMESSAGE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDNOTIFYTEXTMESSAGE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDNOTIFYVOICEMESSAGE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDNOTIFYVOICEMESSAGE                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDRCSMESSAGE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDRCSMESSAGE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDTEXTMESSAGE                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDTEXTMESSAGE                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDVOICEMESSAGE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDVOICEMESSAGE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETACCOUNTDEFAULTPROTECTCONFIGURATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETACCOUNTDEFAULTPROTECTCONFIGURATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETDEFAULTMESSAGEFEEDBACKENABLED                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETDEFAULTMESSAGEFEEDBACKENABLED                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETDEFAULTMESSAGETYPE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETDEFAULTMESSAGETYPE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETDEFAULTSENDERID                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETDEFAULTSENDERID                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETMEDIAMESSAGESPENDLIMITOVERRIDE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETMEDIAMESSAGESPENDLIMITOVERRIDE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETNOTIFYMESSAGESPENDLIMITOVERRIDE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETNOTIFYMESSAGESPENDLIMITOVERRIDE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETRCSMESSAGESPENDLIMITOVERRIDE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETRCSMESSAGESPENDLIMITOVERRIDE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETTEXTMESSAGESPENDLIMITOVERRIDE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETTEXTMESSAGESPENDLIMITOVERRIDE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETVOICEMESSAGESPENDLIMITOVERRIDE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SETVOICEMESSAGESPENDLIMITOVERRIDE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SUBMITREGISTRATIONVERSION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SUBMITREGISTRATIONVERSION                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEVENTDESTINATION                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEVENTDESTINATION                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATENOTIFYCONFIGURATION                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATENOTIFYCONFIGURATION                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPHONENUMBER                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPHONENUMBER                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPOOL                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPOOL                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROTECTCONFIGURATION                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROTECTCONFIGURATION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROTECTCONFIGURATIONCOUNTRYRULESET         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROTECTCONFIGURATIONCOUNTRYRULESET        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERCSAGENT                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERCSAGENT                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESENDERID                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESENDERID                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VERIFYDESTINATIONNUMBER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_VERIFYDESTINATIONNUMBER                         = ::Set(::String){"ThrottlingException"}
    # Associates the specified origination identity with a pool.
    #
    # If the origination identity is a phone number or an Amazon Web
    # Services RCS Agent and is already associated with another pool, an
    # error is returned. A sender ID can be associated with multiple pools.
    #
    # If the origination identity configuration doesn't match the pool's
    # configuration, an error is returned.
    json_operation associate_origination_identity, "AssociateOriginationIdentity", ::AWS::PinpointSMSVoiceV2::AssociateOriginationIdentityRequest, ::AWS::PinpointSMSVoiceV2::AssociateOriginationIdentityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEORIGINATIONIDENTITY, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEORIGINATIONIDENTITY},
      idempotency_token: true

    # Associate a protect configuration with a configuration set. This
    # replaces the configuration sets current protect configuration. A
    # configuration set can only be associated with one protect
    # configuration at a time. A protect configuration can be associated
    # with multiple configuration sets.
    json_operation associate_protect_configuration, "AssociateProtectConfiguration", ::AWS::PinpointSMSVoiceV2::AssociateProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::AssociateProtectConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEPROTECTCONFIGURATION}

    # Returns information about a destination phone number, including
    # whether the number type and whether it is valid, the carrier, and
    # more.
    json_operation carrier_lookup, "CarrierLookup", ::AWS::PinpointSMSVoiceV2::CarrierLookupRequest, ::AWS::PinpointSMSVoiceV2::CarrierLookupResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CARRIERLOOKUP, throttling_error_codes: THROTTLING_ERRORS_CARRIERLOOKUP}

    # Creates a new configuration set. After you create the configuration
    # set, you can add one or more event destinations to it.
    #
    # A configuration set is a set of rules that you apply to the SMS and
    # voice messages that you send.
    #
    # When you send a message, you can optionally specify a single
    # configuration set.
    json_operation create_configuration_set, "CreateConfigurationSet", ::AWS::PinpointSMSVoiceV2::CreateConfigurationSetRequest, ::AWS::PinpointSMSVoiceV2::CreateConfigurationSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONFIGURATIONSET, throttling_error_codes: THROTTLING_ERRORS_CREATECONFIGURATIONSET},
      idempotency_token: true

    # Creates a new event destination in a configuration set.
    #
    # An event destination is a location where you send message events. The
    # event options are Amazon CloudWatch, Amazon Data Firehose, or Amazon
    # SNS. For example, when a message is delivered successfully, you can
    # send information about that event to an event destination, or send
    # notifications to endpoints that are subscribed to an Amazon SNS topic.
    #
    # You can only create one event destination at a time. You must provide
    # a value for a single event destination using either
    # `CloudWatchLogsDestination`, `KinesisFirehoseDestination` or
    # `SnsDestination`. If an event destination isn't provided then an
    # exception is returned.
    #
    # Each configuration set can contain between 0 and 5 event destinations.
    # Each event destination can contain a reference to a single
    # destination, such as a CloudWatch or Firehose destination.
    json_operation create_event_destination, "CreateEventDestination", ::AWS::PinpointSMSVoiceV2::CreateEventDestinationRequest, ::AWS::PinpointSMSVoiceV2::CreateEventDestinationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENTDESTINATION, throttling_error_codes: THROTTLING_ERRORS_CREATEEVENTDESTINATION},
      idempotency_token: true

    # Creates a new notify configuration for managed messaging. A notify
    # configuration defines the settings for sending templated messages,
    # including the display name, use case, enabled channels, and enabled
    # countries.
    json_operation create_notify_configuration, "CreateNotifyConfiguration", ::AWS::PinpointSMSVoiceV2::CreateNotifyConfigurationRequest, ::AWS::PinpointSMSVoiceV2::CreateNotifyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATENOTIFYCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATENOTIFYCONFIGURATION},
      idempotency_token: true

    # Creates a new opt-out list.
    #
    # If the opt-out list name already exists, an error is returned.
    #
    # An opt-out list is a list of phone numbers that are opted out, meaning
    # you can't send SMS or voice messages to them. If end user replies with
    # the keyword "STOP," an entry for the phone number is added to the
    # opt-out list. In addition to STOP, your recipients can use any
    # supported opt-out keyword, such as CANCEL or OPTOUT. For a list of
    # supported opt-out keywords, see [SMS opt
    # out](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-sms-manage.html#channels-sms-manage-optout)
    # in the End User Messaging SMS User Guide.
    json_operation create_opt_out_list, "CreateOptOutList", ::AWS::PinpointSMSVoiceV2::CreateOptOutListRequest, ::AWS::PinpointSMSVoiceV2::CreateOptOutListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEOPTOUTLIST, throttling_error_codes: THROTTLING_ERRORS_CREATEOPTOUTLIST},
      idempotency_token: true

    # Creates a new pool and associates the specified origination identity
    # to the pool. A pool can include one or more phone numbers and
    # SenderIds that are associated with your Amazon Web Services account.
    #
    # The new pool inherits its configuration from the specified origination
    # identity. This includes keywords, message type, opt-out list, two-way
    # configuration, and self-managed opt-out configuration. Deletion
    # protection isn't inherited from the origination identity and defaults
    # to false.
    #
    # A phone number or an Amazon Web Services RCS Agent can belong to only
    # one pool. If the origination identity you specify already belongs to
    # another pool, this operation returns an error. A sender ID can belong
    # to multiple pools.
    json_operation create_pool, "CreatePool", ::AWS::PinpointSMSVoiceV2::CreatePoolRequest, ::AWS::PinpointSMSVoiceV2::CreatePoolResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPOOL, throttling_error_codes: THROTTLING_ERRORS_CREATEPOOL},
      idempotency_token: true

    # Create a new protect configuration. By default all country rule sets
    # for each capability are set to `ALLOW`. Update the country rule sets
    # using `UpdateProtectConfigurationCountryRuleSet`. A protect
    # configurations name is stored as a Tag with the key set to `Name` and
    # value as the name of the protect configuration.
    json_operation create_protect_configuration, "CreateProtectConfiguration", ::AWS::PinpointSMSVoiceV2::CreateProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::CreateProtectConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATEPROTECTCONFIGURATION},
      idempotency_token: true

    # Creates a new RCS agent for sending rich messages through the RCS
    # channel. The RCS agent serves as an origination identity for sending
    # RCS messages to your recipients.
    json_operation create_rcs_agent, "CreateRcsAgent", ::AWS::PinpointSMSVoiceV2::CreateRcsAgentRequest, ::AWS::PinpointSMSVoiceV2::CreateRcsAgentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERCSAGENT, throttling_error_codes: THROTTLING_ERRORS_CREATERCSAGENT},
      idempotency_token: true

    # Creates a new registration based on the **RegistrationType** field.
    json_operation create_registration, "CreateRegistration", ::AWS::PinpointSMSVoiceV2::CreateRegistrationRequest, ::AWS::PinpointSMSVoiceV2::CreateRegistrationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEREGISTRATION},
      idempotency_token: true

    # Associate the registration with an origination identity such as a
    # phone number or sender ID.
    json_operation create_registration_association, "CreateRegistrationAssociation", ::AWS::PinpointSMSVoiceV2::CreateRegistrationAssociationRequest, ::AWS::PinpointSMSVoiceV2::CreateRegistrationAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREGISTRATIONASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATEREGISTRATIONASSOCIATION}

    # Create a new registration attachment to use for uploading a file or a
    # URL to a file. The maximum file size is 5MB and valid file extensions
    # are PDF, JPEG and PNG. For example, many sender ID registrations
    # require a signed “letter of authorization” (LOA) to be submitted.
    #
    # Use either `AttachmentUrl` or `AttachmentBody` to upload your
    # attachment. If both are specified then an exception is returned.
    json_operation create_registration_attachment, "CreateRegistrationAttachment", ::AWS::PinpointSMSVoiceV2::CreateRegistrationAttachmentRequest, ::AWS::PinpointSMSVoiceV2::CreateRegistrationAttachmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREGISTRATIONATTACHMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEREGISTRATIONATTACHMENT},
      idempotency_token: true

    # Create a new version of the registration and increase the
    # **VersionNumber**. The previous version of the registration becomes
    # read-only.
    json_operation create_registration_version, "CreateRegistrationVersion", ::AWS::PinpointSMSVoiceV2::CreateRegistrationVersionRequest, ::AWS::PinpointSMSVoiceV2::CreateRegistrationVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREGISTRATIONVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATEREGISTRATIONVERSION}

    # You can only send messages to verified destination numbers when your
    # account is in the sandbox. You can add up to 10 verified destination
    # numbers.
    json_operation create_verified_destination_number, "CreateVerifiedDestinationNumber", ::AWS::PinpointSMSVoiceV2::CreateVerifiedDestinationNumberRequest, ::AWS::PinpointSMSVoiceV2::CreateVerifiedDestinationNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVERIFIEDDESTINATIONNUMBER, throttling_error_codes: THROTTLING_ERRORS_CREATEVERIFIEDDESTINATIONNUMBER},
      idempotency_token: true

    # Removes the current account default protect configuration.
    json_operation delete_account_default_protect_configuration, "DeleteAccountDefaultProtectConfiguration", ::AWS::PinpointSMSVoiceV2::DeleteAccountDefaultProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::DeleteAccountDefaultProtectConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCOUNTDEFAULTPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETEACCOUNTDEFAULTPROTECTCONFIGURATION}

    # Deletes an existing configuration set.
    #
    # A configuration set is a set of rules that you apply to voice and SMS
    # messages that you send. In a configuration set, you can specify a
    # destination for specific types of events related to voice and SMS
    # messages.
    json_operation delete_configuration_set, "DeleteConfigurationSet", ::AWS::PinpointSMSVoiceV2::DeleteConfigurationSetRequest, ::AWS::PinpointSMSVoiceV2::DeleteConfigurationSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONFIGURATIONSET, throttling_error_codes: THROTTLING_ERRORS_DELETECONFIGURATIONSET}

    # Deletes an existing default message type on a configuration set.
    #
    # A message type is a type of messages that you plan to send. If you
    # send account-related messages or time-sensitive messages such as
    # one-time passcodes, choose **Transactional**. If you plan to send
    # messages that contain marketing material or other promotional content,
    # choose **Promotional**. This setting applies to your entire Amazon Web
    # Services account.
    json_operation delete_default_message_type, "DeleteDefaultMessageType", ::AWS::PinpointSMSVoiceV2::DeleteDefaultMessageTypeRequest, ::AWS::PinpointSMSVoiceV2::DeleteDefaultMessageTypeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDEFAULTMESSAGETYPE, throttling_error_codes: THROTTLING_ERRORS_DELETEDEFAULTMESSAGETYPE}

    # Deletes an existing default sender ID on a configuration set.
    #
    # A default sender ID is the identity that appears on recipients'
    # devices when they receive SMS messages. Support for sender ID
    # capabilities varies by country or region.
    json_operation delete_default_sender_id, "DeleteDefaultSenderId", ::AWS::PinpointSMSVoiceV2::DeleteDefaultSenderIdRequest, ::AWS::PinpointSMSVoiceV2::DeleteDefaultSenderIdResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDEFAULTSENDERID, throttling_error_codes: THROTTLING_ERRORS_DELETEDEFAULTSENDERID}

    # Deletes an existing event destination.
    #
    # An event destination is a location where you send response information
    # about the messages that you send. For example, when a message is
    # delivered successfully, you can send information about that event to
    # an Amazon CloudWatch destination, or send notifications to endpoints
    # that are subscribed to an Amazon SNS topic.
    json_operation delete_event_destination, "DeleteEventDestination", ::AWS::PinpointSMSVoiceV2::DeleteEventDestinationRequest, ::AWS::PinpointSMSVoiceV2::DeleteEventDestinationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEVENTDESTINATION, throttling_error_codes: THROTTLING_ERRORS_DELETEEVENTDESTINATION}

    # Deletes an existing keyword from an origination phone number or pool.
    #
    # A keyword is a word that you can search for on a particular phone
    # number or pool. It is also a specific word or phrase that an end user
    # can send to your number to elicit a response, such as an informational
    # message or a special offer. When your number receives a message that
    # begins with a keyword, End User Messaging SMS responds with a
    # customizable message.
    #
    # Keywords "HELP" and "STOP" can't be deleted or modified.
    json_operation delete_keyword, "DeleteKeyword", ::AWS::PinpointSMSVoiceV2::DeleteKeywordRequest, ::AWS::PinpointSMSVoiceV2::DeleteKeywordResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEKEYWORD, throttling_error_codes: THROTTLING_ERRORS_DELETEKEYWORD}

    # Deletes an account-level monthly spending limit override for sending
    # multimedia messages (MMS). Deleting a spend limit override will set
    # the `EnforcedLimit` to equal the `MaxLimit`, which is controlled by
    # Amazon Web Services. For more information on spend limits (quotas) see
    # [Quotas for Server Migration
    # Service](https://docs.aws.amazon.com/sms-voice/latest/userguide/quotas.html)
    # in the *Server Migration Service User Guide*.
    json_operation delete_media_message_spend_limit_override, "DeleteMediaMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::DeleteMediaMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteMediaMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMEDIAMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETEMEDIAMESSAGESPENDLIMITOVERRIDE}

    # Deletes an existing notify configuration.
    #
    # If deletion protection is enabled, an error is returned.
    json_operation delete_notify_configuration, "DeleteNotifyConfiguration", ::AWS::PinpointSMSVoiceV2::DeleteNotifyConfigurationRequest, ::AWS::PinpointSMSVoiceV2::DeleteNotifyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENOTIFYCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETENOTIFYCONFIGURATION}

    # Deletes an account-level monthly spending limit override for sending
    # notify messages. Deleting a spend limit override will set the
    # `EnforcedLimit` to equal the `MaxLimit`, which is controlled by Amazon
    # Web Services. For more information on spend limits (quotas) see
    # [Quotas](https://docs.aws.amazon.com/sms-voice/latest/userguide/quotas.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation delete_notify_message_spend_limit_override, "DeleteNotifyMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::DeleteNotifyMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteNotifyMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENOTIFYMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETENOTIFYMESSAGESPENDLIMITOVERRIDE}

    # Deletes an existing opted out destination phone number from the
    # specified opt-out list.
    #
    # Each destination phone number can only be deleted once every 30 days.
    #
    # If the specified destination phone number doesn't exist or if the
    # opt-out list doesn't exist, an error is returned.
    json_operation delete_opted_out_number, "DeleteOptedOutNumber", ::AWS::PinpointSMSVoiceV2::DeleteOptedOutNumberRequest, ::AWS::PinpointSMSVoiceV2::DeleteOptedOutNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEOPTEDOUTNUMBER, throttling_error_codes: THROTTLING_ERRORS_DELETEOPTEDOUTNUMBER}

    # Deletes an existing opt-out list. All opted out phone numbers in the
    # opt-out list are deleted.
    #
    # If the specified opt-out list name doesn't exist or is in-use by an
    # origination phone number or pool, an error is returned.
    json_operation delete_opt_out_list, "DeleteOptOutList", ::AWS::PinpointSMSVoiceV2::DeleteOptOutListRequest, ::AWS::PinpointSMSVoiceV2::DeleteOptOutListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEOPTOUTLIST, throttling_error_codes: THROTTLING_ERRORS_DELETEOPTOUTLIST}

    # Deletes an existing pool. Deleting a pool disassociates all
    # origination identities from that pool.
    #
    # If the pool status isn't active or if deletion protection is enabled,
    # an error is returned.
    #
    # A pool is a collection of phone numbers and SenderIds. A pool can
    # include one or more phone numbers and SenderIds that are associated
    # with your Amazon Web Services account.
    json_operation delete_pool, "DeletePool", ::AWS::PinpointSMSVoiceV2::DeletePoolRequest, ::AWS::PinpointSMSVoiceV2::DeletePoolResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPOOL, throttling_error_codes: THROTTLING_ERRORS_DELETEPOOL}

    # Permanently delete the protect configuration. The protect
    # configuration must have deletion protection disabled and must not be
    # associated as the account default protect configuration or associated
    # with a configuration set.
    json_operation delete_protect_configuration, "DeleteProtectConfiguration", ::AWS::PinpointSMSVoiceV2::DeleteProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::DeleteProtectConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETEPROTECTCONFIGURATION}

    # Permanently delete the protect configuration rule set number override.
    json_operation delete_protect_configuration_rule_set_number_override, "DeleteProtectConfigurationRuleSetNumberOverride", ::AWS::PinpointSMSVoiceV2::DeleteProtectConfigurationRuleSetNumberOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteProtectConfigurationRuleSetNumberOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETEPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE}

    # Deletes an existing RCS agent. If deletion protection is enabled, an
    # error is returned.
    json_operation delete_rcs_agent, "DeleteRcsAgent", ::AWS::PinpointSMSVoiceV2::DeleteRcsAgentRequest, ::AWS::PinpointSMSVoiceV2::DeleteRcsAgentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERCSAGENT, throttling_error_codes: THROTTLING_ERRORS_DELETERCSAGENT}

    # Deletes an account-level monthly spending limit override for sending
    # RCS messages. Deleting a spend limit override sets the `EnforcedLimit`
    # to equal the `MaxLimit`, which is set by Amazon Web Services.
    json_operation delete_rcs_message_spend_limit_override, "DeleteRcsMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::DeleteRcsMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteRcsMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERCSMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETERCSMESSAGESPENDLIMITOVERRIDE}

    # Permanently delete an existing registration from your account.
    json_operation delete_registration, "DeleteRegistration", ::AWS::PinpointSMSVoiceV2::DeleteRegistrationRequest, ::AWS::PinpointSMSVoiceV2::DeleteRegistrationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_DELETEREGISTRATION}

    # Permanently delete the specified registration attachment.
    json_operation delete_registration_attachment, "DeleteRegistrationAttachment", ::AWS::PinpointSMSVoiceV2::DeleteRegistrationAttachmentRequest, ::AWS::PinpointSMSVoiceV2::DeleteRegistrationAttachmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREGISTRATIONATTACHMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEREGISTRATIONATTACHMENT}

    # Delete the value in a registration form field.
    json_operation delete_registration_field_value, "DeleteRegistrationFieldValue", ::AWS::PinpointSMSVoiceV2::DeleteRegistrationFieldValueRequest, ::AWS::PinpointSMSVoiceV2::DeleteRegistrationFieldValueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREGISTRATIONFIELDVALUE, throttling_error_codes: THROTTLING_ERRORS_DELETEREGISTRATIONFIELDVALUE}

    # Deletes the resource-based policy document attached to the End User
    # Messaging SMS resource. A shared resource can be a Pool, Opt-out list,
    # Sender Id, or Phone number.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::PinpointSMSVoiceV2::DeleteResourcePolicyRequest, ::AWS::PinpointSMSVoiceV2::DeleteResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY}

    # Deletes an account-level monthly spending limit override for sending
    # text messages. Deleting a spend limit override will set the
    # `EnforcedLimit` to equal the `MaxLimit`, which is controlled by Amazon
    # Web Services. For more information on spend limits (quotas) see
    # [Quotas](https://docs.aws.amazon.com/sms-voice/latest/userguide/quotas.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation delete_text_message_spend_limit_override, "DeleteTextMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::DeleteTextMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteTextMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEXTMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETETEXTMESSAGESPENDLIMITOVERRIDE}

    # Delete a verified destination phone number.
    json_operation delete_verified_destination_number, "DeleteVerifiedDestinationNumber", ::AWS::PinpointSMSVoiceV2::DeleteVerifiedDestinationNumberRequest, ::AWS::PinpointSMSVoiceV2::DeleteVerifiedDestinationNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVERIFIEDDESTINATIONNUMBER, throttling_error_codes: THROTTLING_ERRORS_DELETEVERIFIEDDESTINATIONNUMBER}

    # Deletes an account level monthly spend limit override for sending
    # voice messages. Deleting a spend limit override sets the
    # `EnforcedLimit` equal to the `MaxLimit`, which is controlled by Amazon
    # Web Services. For more information on spending limits (quotas) see
    # [Quotas](https://docs.aws.amazon.com/sms-voice/latest/userguide/quotas.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation delete_voice_message_spend_limit_override, "DeleteVoiceMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::DeleteVoiceMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::DeleteVoiceMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVOICEMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_DELETEVOICEMESSAGESPENDLIMITOVERRIDE}

    # Describes attributes of your Amazon Web Services account. The
    # supported account attributes include account tier, which indicates
    # whether your account is in the sandbox or production environment. When
    # you're ready to move your account out of the sandbox, create an Amazon
    # Web Services Support case for a service limit increase request.
    #
    # New accounts are placed into an SMS or voice sandbox. The sandbox
    # protects both Amazon Web Services end recipients and SMS or voice
    # recipients from fraud and abuse.
    json_operation describe_account_attributes, "DescribeAccountAttributes", ::AWS::PinpointSMSVoiceV2::DescribeAccountAttributesRequest, ::AWS::PinpointSMSVoiceV2::DescribeAccountAttributesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACCOUNTATTRIBUTES, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEACCOUNTATTRIBUTES}

    # Describes the current End User Messaging SMS SMS Voice V2 resource
    # quotas for your account. The description for a quota includes the
    # quota name, current usage toward that quota, and the quota's maximum
    # value.
    #
    # When you establish an Amazon Web Services account, the account has
    # initial quotas on the maximum number of configuration sets, opt-out
    # lists, phone numbers, and pools that you can create in a given Region.
    # For more information see
    # [Quotas](https://docs.aws.amazon.com/sms-voice/latest/userguide/quotas.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation describe_account_limits, "DescribeAccountLimits", ::AWS::PinpointSMSVoiceV2::DescribeAccountLimitsRequest, ::AWS::PinpointSMSVoiceV2::DescribeAccountLimitsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACCOUNTLIMITS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEACCOUNTLIMITS}

    # Describes the specified configuration sets or all in your account.
    #
    # If you specify configuration set names, the output includes
    # information for only the specified configuration sets. If you specify
    # filters, the output includes information for only those configuration
    # sets that meet the filter criteria. If you don't specify configuration
    # set names or filters, the output includes information for all
    # configuration sets.
    #
    # If you specify a configuration set name that isn't valid, an error is
    # returned.
    json_operation describe_configuration_sets, "DescribeConfigurationSets", ::AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsRequest, ::AWS::PinpointSMSVoiceV2::DescribeConfigurationSetsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBECONFIGURATIONSETS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBECONFIGURATIONSETS}

    # Describes the specified keywords or all keywords on your origination
    # phone number or pool.
    #
    # A keyword is a word that you can search for on a particular phone
    # number or pool. It is also a specific word or phrase that an end user
    # can send to your number to elicit a response, such as an informational
    # message or a special offer. When your number receives a message that
    # begins with a keyword, End User Messaging SMS responds with a
    # customizable message.
    #
    # If you specify a keyword that isn't valid, an error is returned.
    json_operation describe_keywords, "DescribeKeywords", ::AWS::PinpointSMSVoiceV2::DescribeKeywordsRequest, ::AWS::PinpointSMSVoiceV2::DescribeKeywordsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEKEYWORDS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEKEYWORDS}

    # Describes the specified notify configurations or all notify
    # configurations in your account.
    #
    # If you specify notify configuration IDs, the output includes
    # information for only the specified notify configurations. If you
    # specify filters, the output includes information for only those notify
    # configurations that meet the filter criteria. If you don't specify
    # notify configuration IDs or filters, the output includes information
    # for all notify configurations.
    #
    # If you specify a notify configuration ID that isn't valid, an error is
    # returned.
    json_operation describe_notify_configurations, "DescribeNotifyConfigurations", ::AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsRequest, ::AWS::PinpointSMSVoiceV2::DescribeNotifyConfigurationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBENOTIFYCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBENOTIFYCONFIGURATIONS}

    # Describes the specified notify templates or all notify templates in
    # your account.
    #
    # If you specify template IDs, the output includes information for only
    # the specified notify templates. If you specify filters, the output
    # includes information for only those notify templates that meet the
    # filter criteria. If you don't specify template IDs or filters, the
    # output includes information for all notify templates.
    #
    # If you specify a template ID that isn't valid, an error is returned.
    json_operation describe_notify_templates, "DescribeNotifyTemplates", ::AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesRequest, ::AWS::PinpointSMSVoiceV2::DescribeNotifyTemplatesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBENOTIFYTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_DESCRIBENOTIFYTEMPLATES}

    # Describes the specified opted out destination numbers or all opted out
    # destination numbers in an opt-out list.
    #
    # If you specify opted out numbers, the output includes information for
    # only the specified opted out numbers. If you specify filters, the
    # output includes information for only those opted out numbers that meet
    # the filter criteria. If you don't specify opted out numbers or
    # filters, the output includes information for all opted out destination
    # numbers in your opt-out list.
    #
    # If you specify an opted out number that isn't valid, an exception is
    # returned.
    json_operation describe_opted_out_numbers, "DescribeOptedOutNumbers", ::AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersRequest, ::AWS::PinpointSMSVoiceV2::DescribeOptedOutNumbersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEOPTEDOUTNUMBERS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEOPTEDOUTNUMBERS}

    # Describes the specified opt-out list or all opt-out lists in your
    # account.
    #
    # If you specify opt-out list names, the output includes information for
    # only the specified opt-out lists. Opt-out lists include only those
    # that meet the filter criteria. If you don't specify opt-out list names
    # or filters, the output includes information for all opt-out lists.
    #
    # If you specify an opt-out list name that isn't valid, an error is
    # returned.
    json_operation describe_opt_out_lists, "DescribeOptOutLists", ::AWS::PinpointSMSVoiceV2::DescribeOptOutListsRequest, ::AWS::PinpointSMSVoiceV2::DescribeOptOutListsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEOPTOUTLISTS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEOPTOUTLISTS}

    # Describes the specified origination phone number, or all the phone
    # numbers in your account.
    #
    # If you specify phone number IDs, the output includes information for
    # only the specified phone numbers. If you specify filters, the output
    # includes information for only those phone numbers that meet the filter
    # criteria. If you don't specify phone number IDs or filters, the output
    # includes information for all phone numbers.
    #
    # If you specify a phone number ID that isn't valid, an error is
    # returned.
    json_operation describe_phone_numbers, "DescribePhoneNumbers", ::AWS::PinpointSMSVoiceV2::DescribePhoneNumbersRequest, ::AWS::PinpointSMSVoiceV2::DescribePhoneNumbersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPHONENUMBERS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEPHONENUMBERS}

    # Retrieves the specified pools or all pools associated with your Amazon
    # Web Services account.
    #
    # If you specify pool IDs, the output includes information for only the
    # specified pools. If you specify filters, the output includes
    # information for only those pools that meet the filter criteria. If you
    # don't specify pool IDs or filters, the output includes information for
    # all pools.
    #
    # If you specify a pool ID that isn't valid, an error is returned.
    #
    # A pool is a collection of phone numbers and SenderIds. A pool can
    # include one or more phone numbers and SenderIds that are associated
    # with your Amazon Web Services account.
    json_operation describe_pools, "DescribePools", ::AWS::PinpointSMSVoiceV2::DescribePoolsRequest, ::AWS::PinpointSMSVoiceV2::DescribePoolsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPOOLS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEPOOLS}

    # Retrieves the protect configurations that match any of filters. If a
    # filter isn’t provided then all protect configurations are returned.
    json_operation describe_protect_configurations, "DescribeProtectConfigurations", ::AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsRequest, ::AWS::PinpointSMSVoiceV2::DescribeProtectConfigurationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPROTECTCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEPROTECTCONFIGURATIONS}

    # Retrieves the per-country launch status of an RCS agent, including
    # carrier-level details for each country.
    json_operation describe_rcs_agent_country_launch_status, "DescribeRcsAgentCountryLaunchStatus", ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusRequest, ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentCountryLaunchStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBERCSAGENTCOUNTRYLAUNCHSTATUS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBERCSAGENTCOUNTRYLAUNCHSTATUS}

    # Retrieves the specified RCS agents or all RCS agents associated with
    # your Amazon Web Services account.
    #
    # If you specify RCS agent IDs, the output includes information for only
    # the specified RCS agents. If you specify filters, the output includes
    # information for only those RCS agents that meet the filter criteria.
    # If you don't specify RCS agent IDs or filters, the output includes
    # information for all RCS agents.
    json_operation describe_rcs_agents, "DescribeRcsAgents", ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRcsAgentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBERCSAGENTS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBERCSAGENTS}

    # Retrieves the specified registration attachments or all registration
    # attachments associated with your Amazon Web Services account.
    json_operation describe_registration_attachments, "DescribeRegistrationAttachments", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationAttachmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONATTACHMENTS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONATTACHMENTS}

    # Retrieves the specified registration type field definitions. You can
    # use DescribeRegistrationFieldDefinitions to view the requirements for
    # creating, filling out, and submitting each registration type.
    json_operation describe_registration_field_definitions, "DescribeRegistrationFieldDefinitions", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldDefinitionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONFIELDDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONFIELDDEFINITIONS}

    # Retrieves the specified registration field values.
    json_operation describe_registration_field_values, "DescribeRegistrationFieldValues", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationFieldValuesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONFIELDVALUES, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONFIELDVALUES}

    # Retrieves the specified registrations.
    json_operation describe_registrations, "DescribeRegistrations", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONS}

    # Retrieves the specified registration section definitions. You can use
    # DescribeRegistrationSectionDefinitions to view the requirements for
    # creating, filling out, and submitting each registration type.
    json_operation describe_registration_section_definitions, "DescribeRegistrationSectionDefinitions", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationSectionDefinitionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONSECTIONDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONSECTIONDEFINITIONS}

    # Retrieves the specified registration type definitions. You can use
    # DescribeRegistrationTypeDefinitions to view the requirements for
    # creating, filling out, and submitting each registration type.
    json_operation describe_registration_type_definitions, "DescribeRegistrationTypeDefinitions", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationTypeDefinitionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONTYPEDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONTYPEDEFINITIONS}

    # Retrieves the specified registration version.
    json_operation describe_registration_versions, "DescribeRegistrationVersions", ::AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsRequest, ::AWS::PinpointSMSVoiceV2::DescribeRegistrationVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEREGISTRATIONVERSIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEREGISTRATIONVERSIONS}

    # Describes the specified SenderIds or all SenderIds associated with
    # your Amazon Web Services account.
    #
    # If you specify SenderIds, the output includes information for only the
    # specified SenderIds. If you specify filters, the output includes
    # information for only those SenderIds that meet the filter criteria. If
    # you don't specify SenderIds or filters, the output includes
    # information for all SenderIds.
    #
    # f you specify a sender ID that isn't valid, an error is returned.
    json_operation describe_sender_ids, "DescribeSenderIds", ::AWS::PinpointSMSVoiceV2::DescribeSenderIdsRequest, ::AWS::PinpointSMSVoiceV2::DescribeSenderIdsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESENDERIDS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBESENDERIDS}

    # Describes the current monthly spend limits for sending voice and text
    # messages.
    #
    # When you establish an Amazon Web Services account, the account has
    # initial monthly spend limit in a given Region. For more information on
    # increasing your monthly spend limit, see [Requesting increases to your
    # monthly SMS, MMS, or Voice spending
    # quota](https://docs.aws.amazon.com/sms-voice/latest/userguide/awssupport-spend-threshold.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation describe_spend_limits, "DescribeSpendLimits", ::AWS::PinpointSMSVoiceV2::DescribeSpendLimitsRequest, ::AWS::PinpointSMSVoiceV2::DescribeSpendLimitsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESPENDLIMITS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBESPENDLIMITS}

    # Retrieves the specified verified destination numbers.
    json_operation describe_verified_destination_numbers, "DescribeVerifiedDestinationNumbers", ::AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersRequest, ::AWS::PinpointSMSVoiceV2::DescribeVerifiedDestinationNumbersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEVERIFIEDDESTINATIONNUMBERS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEVERIFIEDDESTINATIONNUMBERS}

    # Removes the specified origination identity from an existing pool.
    #
    # If the origination identity isn't associated with the specified pool,
    # an error is returned.
    json_operation disassociate_origination_identity, "DisassociateOriginationIdentity", ::AWS::PinpointSMSVoiceV2::DisassociateOriginationIdentityRequest, ::AWS::PinpointSMSVoiceV2::DisassociateOriginationIdentityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEORIGINATIONIDENTITY, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEORIGINATIONIDENTITY},
      idempotency_token: true

    # Disassociate a protect configuration from a configuration set.
    json_operation disassociate_protect_configuration, "DisassociateProtectConfiguration", ::AWS::PinpointSMSVoiceV2::DisassociateProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::DisassociateProtectConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEPROTECTCONFIGURATION}

    # Discard the current version of the registration.
    json_operation discard_registration_version, "DiscardRegistrationVersion", ::AWS::PinpointSMSVoiceV2::DiscardRegistrationVersionRequest, ::AWS::PinpointSMSVoiceV2::DiscardRegistrationVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISCARDREGISTRATIONVERSION, throttling_error_codes: THROTTLING_ERRORS_DISCARDREGISTRATIONVERSION}

    # Retrieve the CountryRuleSet for the specified NumberCapability from a
    # protect configuration.
    json_operation get_protect_configuration_country_rule_set, "GetProtectConfigurationCountryRuleSet", ::AWS::PinpointSMSVoiceV2::GetProtectConfigurationCountryRuleSetRequest, ::AWS::PinpointSMSVoiceV2::GetProtectConfigurationCountryRuleSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROTECTCONFIGURATIONCOUNTRYRULESET, throttling_error_codes: THROTTLING_ERRORS_GETPROTECTCONFIGURATIONCOUNTRYRULESET}

    # Retrieves the JSON text of the resource-based policy document attached
    # to the End User Messaging SMS resource. A shared resource can be a
    # Pool, Opt-out list, Sender Id, or Phone number.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::PinpointSMSVoiceV2::GetResourcePolicyRequest, ::AWS::PinpointSMSVoiceV2::GetResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Retrieves a list of phone numbers that are available to request, based
    # on the country, capabilities, and number type that you specify. You
    # can optionally provide a number preference to return only numbers that
    # match a specific digit pattern.
    #
    # If no numbers match your search, this operation returns an empty list
    # rather than an error. This operation currently supports only `TEN_DLC`
    # number types in the `US`.
    json_operation list_available_phone_numbers, "ListAvailablePhoneNumbers", ::AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersRequest, ::AWS::PinpointSMSVoiceV2::ListAvailablePhoneNumbersResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAVAILABLEPHONENUMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTAVAILABLEPHONENUMBERS}

    # Lists countries that support notify messaging. You can optionally
    # filter by channel, use case, or tier.
    json_operation list_notify_countries, "ListNotifyCountries", ::AWS::PinpointSMSVoiceV2::ListNotifyCountriesRequest, ::AWS::PinpointSMSVoiceV2::ListNotifyCountriesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFYCOUNTRIES, throttling_error_codes: THROTTLING_ERRORS_LISTNOTIFYCOUNTRIES}

    # Lists all associated origination identities in your pool.
    #
    # If you specify filters, the output includes information for only those
    # origination identities that meet the filter criteria.
    json_operation list_pool_origination_identities, "ListPoolOriginationIdentities", ::AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesRequest, ::AWS::PinpointSMSVoiceV2::ListPoolOriginationIdentitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOOLORIGINATIONIDENTITIES, throttling_error_codes: THROTTLING_ERRORS_LISTPOOLORIGINATIONIDENTITIES}

    # Retrieve all of the protect configuration rule set number overrides
    # that match the filters.
    json_operation list_protect_configuration_rule_set_number_overrides, "ListProtectConfigurationRuleSetNumberOverrides", ::AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesRequest, ::AWS::PinpointSMSVoiceV2::ListProtectConfigurationRuleSetNumberOverridesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDES, throttling_error_codes: THROTTLING_ERRORS_LISTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDES}

    # Retrieve all of the origination identities that are associated with a
    # registration.
    json_operation list_registration_associations, "ListRegistrationAssociations", ::AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsRequest, ::AWS::PinpointSMSVoiceV2::ListRegistrationAssociationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREGISTRATIONASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTREGISTRATIONASSOCIATIONS}

    # List all tags associated with a resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PinpointSMSVoiceV2::ListTagsForResourceRequest, ::AWS::PinpointSMSVoiceV2::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Creates or updates a keyword configuration on an origination phone
    # number or pool.
    #
    # A keyword is a word that you can search for on a particular phone
    # number or pool. It is also a specific word or phrase that an end user
    # can send to your number to elicit a response, such as an informational
    # message or a special offer. When your number receives a message that
    # begins with a keyword, End User Messaging SMS responds with a
    # customizable message.
    #
    # If you specify a keyword that isn't valid, an error is returned.
    json_operation put_keyword, "PutKeyword", ::AWS::PinpointSMSVoiceV2::PutKeywordRequest, ::AWS::PinpointSMSVoiceV2::PutKeywordResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTKEYWORD, throttling_error_codes: THROTTLING_ERRORS_PUTKEYWORD}

    # Set the MessageFeedbackStatus as `RECEIVED` or `FAILED` for the passed
    # in MessageId.
    #
    # If you use message feedback then you must update message feedback
    # record. When you receive a signal that a user has received the message
    # you must use `PutMessageFeedback` to set the message feedback record
    # as `RECEIVED`; Otherwise, an hour after the message feedback record is
    # set to `FAILED`.
    json_operation put_message_feedback, "PutMessageFeedback", ::AWS::PinpointSMSVoiceV2::PutMessageFeedbackRequest, ::AWS::PinpointSMSVoiceV2::PutMessageFeedbackResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTMESSAGEFEEDBACK, throttling_error_codes: THROTTLING_ERRORS_PUTMESSAGEFEEDBACK}

    # Creates an opted out destination phone number in the opt-out list.
    #
    # If the destination phone number isn't valid or if the specified
    # opt-out list doesn't exist, an error is returned.
    json_operation put_opted_out_number, "PutOptedOutNumber", ::AWS::PinpointSMSVoiceV2::PutOptedOutNumberRequest, ::AWS::PinpointSMSVoiceV2::PutOptedOutNumberResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTOPTEDOUTNUMBER, throttling_error_codes: THROTTLING_ERRORS_PUTOPTEDOUTNUMBER}

    # Create or update a phone number rule override and associate it with a
    # protect configuration.
    json_operation put_protect_configuration_rule_set_number_override, "PutProtectConfigurationRuleSetNumberOverride", ::AWS::PinpointSMSVoiceV2::PutProtectConfigurationRuleSetNumberOverrideRequest, ::AWS::PinpointSMSVoiceV2::PutProtectConfigurationRuleSetNumberOverrideResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE, throttling_error_codes: THROTTLING_ERRORS_PUTPROTECTCONFIGURATIONRULESETNUMBEROVERRIDE},
      idempotency_token: true

    # Creates or updates a field value for a registration.
    json_operation put_registration_field_value, "PutRegistrationFieldValue", ::AWS::PinpointSMSVoiceV2::PutRegistrationFieldValueRequest, ::AWS::PinpointSMSVoiceV2::PutRegistrationFieldValueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTREGISTRATIONFIELDVALUE, throttling_error_codes: THROTTLING_ERRORS_PUTREGISTRATIONFIELDVALUE}

    # Attaches a resource-based policy to a End User Messaging SMS
    # resource(phone number, sender Id, phone poll, or opt-out list) that is
    # used for sharing the resource. A shared resource can be a Pool,
    # Opt-out list, Sender Id, or Phone number. For more information about
    # resource-based policies, see [Working with shared
    # resources](https://docs.aws.amazon.com/sms-voice/latest/userguide/shared-resources.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::PinpointSMSVoiceV2::PutResourcePolicyRequest, ::AWS::PinpointSMSVoiceV2::PutResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Releases an existing origination phone number in your account. Once
    # released, a phone number is no longer available for sending messages.
    #
    # If the origination phone number has deletion protection enabled or is
    # associated with a pool, an error is returned.
    json_operation release_phone_number, "ReleasePhoneNumber", ::AWS::PinpointSMSVoiceV2::ReleasePhoneNumberRequest, ::AWS::PinpointSMSVoiceV2::ReleasePhoneNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RELEASEPHONENUMBER, throttling_error_codes: THROTTLING_ERRORS_RELEASEPHONENUMBER}

    # Releases an existing sender ID in your account.
    json_operation release_sender_id, "ReleaseSenderId", ::AWS::PinpointSMSVoiceV2::ReleaseSenderIdRequest, ::AWS::PinpointSMSVoiceV2::ReleaseSenderIdResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RELEASESENDERID, throttling_error_codes: THROTTLING_ERRORS_RELEASESENDERID}

    # Request an origination phone number for use in your account. For more
    # information on phone number request see [Request a phone
    # number](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-request.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation request_phone_number, "RequestPhoneNumber", ::AWS::PinpointSMSVoiceV2::RequestPhoneNumberRequest, ::AWS::PinpointSMSVoiceV2::RequestPhoneNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REQUESTPHONENUMBER, throttling_error_codes: THROTTLING_ERRORS_REQUESTPHONENUMBER},
      idempotency_token: true

    # Request a new sender ID that doesn't require registration.
    json_operation request_sender_id, "RequestSenderId", ::AWS::PinpointSMSVoiceV2::RequestSenderIdRequest, ::AWS::PinpointSMSVoiceV2::RequestSenderIdResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REQUESTSENDERID, throttling_error_codes: THROTTLING_ERRORS_REQUESTSENDERID},
      idempotency_token: true

    # Before you can send test messages to a verified destination phone
    # number you need to opt-in the verified destination phone number.
    # Creates a new text message with a verification code and send it to a
    # verified destination phone number. Once you have the verification code
    # use VerifyDestinationNumber to opt-in the verified destination phone
    # number to receive messages.
    json_operation send_destination_number_verification_code, "SendDestinationNumberVerificationCode", ::AWS::PinpointSMSVoiceV2::SendDestinationNumberVerificationCodeRequest, ::AWS::PinpointSMSVoiceV2::SendDestinationNumberVerificationCodeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDDESTINATIONNUMBERVERIFICATIONCODE, throttling_error_codes: THROTTLING_ERRORS_SENDDESTINATIONNUMBERVERIFICATIONCODE}

    # Creates a new multimedia message (MMS) and sends it to a recipient's
    # phone number.
    json_operation send_media_message, "SendMediaMessage", ::AWS::PinpointSMSVoiceV2::SendMediaMessageRequest, ::AWS::PinpointSMSVoiceV2::SendMediaMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDMEDIAMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDMEDIAMESSAGE}

    # Sends a templated text message through a notify configuration to a
    # recipient's phone number.
    json_operation send_notify_text_message, "SendNotifyTextMessage", ::AWS::PinpointSMSVoiceV2::SendNotifyTextMessageRequest, ::AWS::PinpointSMSVoiceV2::SendNotifyTextMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDNOTIFYTEXTMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDNOTIFYTEXTMESSAGE}

    # Sends a templated voice message through a notify configuration to a
    # recipient's phone number.
    json_operation send_notify_voice_message, "SendNotifyVoiceMessage", ::AWS::PinpointSMSVoiceV2::SendNotifyVoiceMessageRequest, ::AWS::PinpointSMSVoiceV2::SendNotifyVoiceMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDNOTIFYVOICEMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDNOTIFYVOICEMESSAGE}

    # Creates a new RCS message and sends it to a recipient's phone number.
    # RCS messages support rich content including text, files, rich cards,
    # and carousels with interactive suggested actions.
    json_operation send_rcs_message, "SendRcsMessage", ::AWS::PinpointSMSVoiceV2::SendRcsMessageRequest, ::AWS::PinpointSMSVoiceV2::SendRcsMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDRCSMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDRCSMESSAGE}

    # Creates a new text message and sends it to a recipient's phone number.
    # SendTextMessage only sends an SMS message to one recipient each time
    # it is invoked.
    #
    # SMS throughput limits are measured in Message Parts per Second (MPS).
    # Your MPS limit depends on the destination country of your messages, as
    # well as the type of phone number (origination number) that you use to
    # send the message. For more information about MPS, see [Message Parts
    # per Second (MPS)
    # limits](https://docs.aws.amazon.com/sms-voice/latest/userguide/sms-limitations-mps.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation send_text_message, "SendTextMessage", ::AWS::PinpointSMSVoiceV2::SendTextMessageRequest, ::AWS::PinpointSMSVoiceV2::SendTextMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDTEXTMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDTEXTMESSAGE}

    # Allows you to send a request that sends a voice message. This
    # operation uses [Amazon Polly](http://aws.amazon.com/polly/) to convert
    # a text script into a voice message.
    json_operation send_voice_message, "SendVoiceMessage", ::AWS::PinpointSMSVoiceV2::SendVoiceMessageRequest, ::AWS::PinpointSMSVoiceV2::SendVoiceMessageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDVOICEMESSAGE, throttling_error_codes: THROTTLING_ERRORS_SENDVOICEMESSAGE}

    # Set a protect configuration as your account default. You can only have
    # one account default protect configuration at a time. The current
    # account default protect configuration is replaced with the provided
    # protect configuration.
    json_operation set_account_default_protect_configuration, "SetAccountDefaultProtectConfiguration", ::AWS::PinpointSMSVoiceV2::SetAccountDefaultProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::SetAccountDefaultProtectConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETACCOUNTDEFAULTPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_SETACCOUNTDEFAULTPROTECTCONFIGURATION}

    # Sets a configuration set's default for message feedback.
    json_operation set_default_message_feedback_enabled, "SetDefaultMessageFeedbackEnabled", ::AWS::PinpointSMSVoiceV2::SetDefaultMessageFeedbackEnabledRequest, ::AWS::PinpointSMSVoiceV2::SetDefaultMessageFeedbackEnabledResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETDEFAULTMESSAGEFEEDBACKENABLED, throttling_error_codes: THROTTLING_ERRORS_SETDEFAULTMESSAGEFEEDBACKENABLED}

    # Sets the default message type on a configuration set.
    #
    # Choose the category of SMS messages that you plan to send from this
    # account. If you send account-related messages or time-sensitive
    # messages such as one-time passcodes, choose **Transactional**. If you
    # plan to send messages that contain marketing material or other
    # promotional content, choose **Promotional**. This setting applies to
    # your entire Amazon Web Services account.
    json_operation set_default_message_type, "SetDefaultMessageType", ::AWS::PinpointSMSVoiceV2::SetDefaultMessageTypeRequest, ::AWS::PinpointSMSVoiceV2::SetDefaultMessageTypeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETDEFAULTMESSAGETYPE, throttling_error_codes: THROTTLING_ERRORS_SETDEFAULTMESSAGETYPE}

    # Sets default sender ID on a configuration set.
    #
    # When sending a text message to a destination country that supports
    # sender IDs, the default sender ID on the configuration set specified
    # will be used if no dedicated origination phone numbers or registered
    # sender IDs are available in your account.
    json_operation set_default_sender_id, "SetDefaultSenderId", ::AWS::PinpointSMSVoiceV2::SetDefaultSenderIdRequest, ::AWS::PinpointSMSVoiceV2::SetDefaultSenderIdResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETDEFAULTSENDERID, throttling_error_codes: THROTTLING_ERRORS_SETDEFAULTSENDERID}

    # Sets an account level monthly spend limit override for sending MMS
    # messages. The requested spend limit must be less than or equal to the
    # `MaxLimit`, which is set by Amazon Web Services.
    json_operation set_media_message_spend_limit_override, "SetMediaMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::SetMediaMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::SetMediaMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETMEDIAMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_SETMEDIAMESSAGESPENDLIMITOVERRIDE}

    # Sets an account level monthly spend limit override for sending notify
    # messages. The requested spend limit must be less than or equal to the
    # `MaxLimit`, which is set by Amazon Web Services.
    json_operation set_notify_message_spend_limit_override, "SetNotifyMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::SetNotifyMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::SetNotifyMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETNOTIFYMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_SETNOTIFYMESSAGESPENDLIMITOVERRIDE}

    # Sets an account level monthly spend limit override for sending RCS
    # messages. The requested spend limit must be less than or equal to the
    # `MaxLimit`, which is set by Amazon Web Services.
    json_operation set_rcs_message_spend_limit_override, "SetRcsMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::SetRcsMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::SetRcsMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETRCSMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_SETRCSMESSAGESPENDLIMITOVERRIDE}

    # Sets an account level monthly spend limit override for sending text
    # messages. The requested spend limit must be less than or equal to the
    # `MaxLimit`, which is set by Amazon Web Services.
    json_operation set_text_message_spend_limit_override, "SetTextMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::SetTextMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::SetTextMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETTEXTMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_SETTEXTMESSAGESPENDLIMITOVERRIDE}

    # Sets an account level monthly spend limit override for sending voice
    # messages. The requested spend limit must be less than or equal to the
    # `MaxLimit`, which is set by Amazon Web Services.
    json_operation set_voice_message_spend_limit_override, "SetVoiceMessageSpendLimitOverride", ::AWS::PinpointSMSVoiceV2::SetVoiceMessageSpendLimitOverrideRequest, ::AWS::PinpointSMSVoiceV2::SetVoiceMessageSpendLimitOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETVOICEMESSAGESPENDLIMITOVERRIDE, throttling_error_codes: THROTTLING_ERRORS_SETVOICEMESSAGESPENDLIMITOVERRIDE}

    # Submit the specified registration for review and approval.
    json_operation submit_registration_version, "SubmitRegistrationVersion", ::AWS::PinpointSMSVoiceV2::SubmitRegistrationVersionRequest, ::AWS::PinpointSMSVoiceV2::SubmitRegistrationVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SUBMITREGISTRATIONVERSION, throttling_error_codes: THROTTLING_ERRORS_SUBMITREGISTRATIONVERSION}

    # Adds or overwrites only the specified tags for the specified resource.
    # When you specify an existing tag key, the value is overwritten with
    # the new value. Each tag consists of a key and an optional value. Tag
    # keys must be unique per resource. For more information about tags, see
    # [Tags](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-tags.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation tag_resource, "TagResource", ::AWS::PinpointSMSVoiceV2::TagResourceRequest, ::AWS::PinpointSMSVoiceV2::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the association of the specified tags from a resource. For
    # more information on tags see
    # [Tags](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-tags.html)
    # in the *End User Messaging SMS User Guide*.
    json_operation untag_resource, "UntagResource", ::AWS::PinpointSMSVoiceV2::UntagResourceRequest, ::AWS::PinpointSMSVoiceV2::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an existing event destination in a configuration set. You can
    # update the IAM role ARN for CloudWatch Logs and Firehose. You can also
    # enable or disable the event destination.
    #
    # You may want to update an event destination to change its matching
    # event types or updating the destination resource ARN. You can't change
    # an event destination's type between CloudWatch Logs, Firehose, and
    # Amazon SNS.
    json_operation update_event_destination, "UpdateEventDestination", ::AWS::PinpointSMSVoiceV2::UpdateEventDestinationRequest, ::AWS::PinpointSMSVoiceV2::UpdateEventDestinationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEVENTDESTINATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEEVENTDESTINATION}

    # Updates an existing notify configuration. You can update the default
    # template, pool association, enabled channels, enabled countries, and
    # deletion protection settings.
    json_operation update_notify_configuration, "UpdateNotifyConfiguration", ::AWS::PinpointSMSVoiceV2::UpdateNotifyConfigurationRequest, ::AWS::PinpointSMSVoiceV2::UpdateNotifyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATENOTIFYCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATENOTIFYCONFIGURATION}

    # Updates the configuration of an existing origination phone number. You
    # can update the opt-out list, enable or disable two-way messaging,
    # change the TwoWayChannelArn, enable or disable self-managed opt-outs,
    # and enable or disable deletion protection.
    #
    # If the origination phone number is associated with a pool, an error is
    # returned.
    json_operation update_phone_number, "UpdatePhoneNumber", ::AWS::PinpointSMSVoiceV2::UpdatePhoneNumberRequest, ::AWS::PinpointSMSVoiceV2::UpdatePhoneNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPHONENUMBER, throttling_error_codes: THROTTLING_ERRORS_UPDATEPHONENUMBER}

    # Updates the configuration of an existing pool. You can update the
    # opt-out list, enable or disable two-way messaging, change the
    # `TwoWayChannelArn`, enable or disable self-managed opt-outs, enable or
    # disable deletion protection, and enable or disable shared routes.
    json_operation update_pool, "UpdatePool", ::AWS::PinpointSMSVoiceV2::UpdatePoolRequest, ::AWS::PinpointSMSVoiceV2::UpdatePoolResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPOOL, throttling_error_codes: THROTTLING_ERRORS_UPDATEPOOL}

    # Update the setting for an existing protect configuration.
    json_operation update_protect_configuration, "UpdateProtectConfiguration", ::AWS::PinpointSMSVoiceV2::UpdateProtectConfigurationRequest, ::AWS::PinpointSMSVoiceV2::UpdateProtectConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROTECTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROTECTCONFIGURATION}

    # Update a country rule set to `ALLOW`, `BLOCK`, `MONITOR`, or `FILTER`
    # messages to be sent to the specified destination counties. You can
    # update one or multiple countries at a time. The updates are only
    # applied to the specified NumberCapability type.
    json_operation update_protect_configuration_country_rule_set, "UpdateProtectConfigurationCountryRuleSet", ::AWS::PinpointSMSVoiceV2::UpdateProtectConfigurationCountryRuleSetRequest, ::AWS::PinpointSMSVoiceV2::UpdateProtectConfigurationCountryRuleSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROTECTCONFIGURATIONCOUNTRYRULESET, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROTECTCONFIGURATIONCOUNTRYRULESET}

    # Updates the configuration of an existing RCS agent. You can update the
    # opt-out list, deletion protection, two-way messaging settings, and
    # self-managed opt-outs configuration.
    json_operation update_rcs_agent, "UpdateRcsAgent", ::AWS::PinpointSMSVoiceV2::UpdateRcsAgentRequest, ::AWS::PinpointSMSVoiceV2::UpdateRcsAgentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERCSAGENT, throttling_error_codes: THROTTLING_ERRORS_UPDATERCSAGENT}

    # Updates the configuration of an existing sender ID.
    json_operation update_sender_id, "UpdateSenderId", ::AWS::PinpointSMSVoiceV2::UpdateSenderIdRequest, ::AWS::PinpointSMSVoiceV2::UpdateSenderIdResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESENDERID, throttling_error_codes: THROTTLING_ERRORS_UPDATESENDERID}

    # Use the verification code that was received by the verified
    # destination phone number to opt-in the verified destination phone
    # number to receive more messages.
    json_operation verify_destination_number, "VerifyDestinationNumber", ::AWS::PinpointSMSVoiceV2::VerifyDestinationNumberRequest, ::AWS::PinpointSMSVoiceV2::VerifyDestinationNumberResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VERIFYDESTINATIONNUMBER, throttling_error_codes: THROTTLING_ERRORS_VERIFYDESTINATIONNUMBER}

    def describe_account_attributes_pages(input : DescribeAccountAttributesRequest) : ::Iterator(DescribeAccountAttributesResponse)
      Paginators::DescribeAccountAttributes.new(self, input)
    end

    define_kwargs_overload(:describe_account_attributes_pages, DescribeAccountAttributesRequest, ::Iterator(DescribeAccountAttributesResponse))

    def describe_account_attributes_each_item(input : DescribeAccountAttributesRequest) : ::Iterator(AccountAttribute)
      describe_account_attributes_pages(input).flat_map do |page|
        page.account_attributes || ::Array(AccountAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_account_attributes_each_item, DescribeAccountAttributesRequest, ::Iterator(AccountAttribute))

    def describe_account_limits_pages(input : DescribeAccountLimitsRequest) : ::Iterator(DescribeAccountLimitsResponse)
      Paginators::DescribeAccountLimits.new(self, input)
    end

    define_kwargs_overload(:describe_account_limits_pages, DescribeAccountLimitsRequest, ::Iterator(DescribeAccountLimitsResponse))

    def describe_account_limits_each_item(input : DescribeAccountLimitsRequest) : ::Iterator(AccountLimit)
      describe_account_limits_pages(input).flat_map do |page|
        page.account_limits || ::Array(AccountLimit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_account_limits_each_item, DescribeAccountLimitsRequest, ::Iterator(AccountLimit))

    def describe_configuration_sets_pages(input : DescribeConfigurationSetsRequest) : ::Iterator(DescribeConfigurationSetsResponse)
      Paginators::DescribeConfigurationSets.new(self, input)
    end

    define_kwargs_overload(:describe_configuration_sets_pages, DescribeConfigurationSetsRequest, ::Iterator(DescribeConfigurationSetsResponse))

    def describe_configuration_sets_each_item(input : DescribeConfigurationSetsRequest) : ::Iterator(ConfigurationSetInformation)
      describe_configuration_sets_pages(input).flat_map do |page|
        page.configuration_sets || ::Array(ConfigurationSetInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_configuration_sets_each_item, DescribeConfigurationSetsRequest, ::Iterator(ConfigurationSetInformation))

    def describe_keywords_pages(input : DescribeKeywordsRequest) : ::Iterator(DescribeKeywordsResponse)
      Paginators::DescribeKeywords.new(self, input)
    end

    define_kwargs_overload(:describe_keywords_pages, DescribeKeywordsRequest, ::Iterator(DescribeKeywordsResponse))

    def describe_keywords_each_item(input : DescribeKeywordsRequest) : ::Iterator(KeywordInformation)
      describe_keywords_pages(input).flat_map do |page|
        page.keywords || ::Array(KeywordInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_keywords_each_item, DescribeKeywordsRequest, ::Iterator(KeywordInformation))

    def describe_notify_configurations_pages(input : DescribeNotifyConfigurationsRequest) : ::Iterator(DescribeNotifyConfigurationsResponse)
      Paginators::DescribeNotifyConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_notify_configurations_pages, DescribeNotifyConfigurationsRequest, ::Iterator(DescribeNotifyConfigurationsResponse))

    def describe_notify_configurations_each_item(input : DescribeNotifyConfigurationsRequest) : ::Iterator(NotifyConfigurationInformation)
      describe_notify_configurations_pages(input).flat_map do |page|
        page.notify_configurations || ::Array(NotifyConfigurationInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_notify_configurations_each_item, DescribeNotifyConfigurationsRequest, ::Iterator(NotifyConfigurationInformation))

    def describe_notify_templates_pages(input : DescribeNotifyTemplatesRequest) : ::Iterator(DescribeNotifyTemplatesResponse)
      Paginators::DescribeNotifyTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_notify_templates_pages, DescribeNotifyTemplatesRequest, ::Iterator(DescribeNotifyTemplatesResponse))

    def describe_notify_templates_each_item(input : DescribeNotifyTemplatesRequest) : ::Iterator(NotifyTemplateInformation)
      describe_notify_templates_pages(input).flat_map do |page|
        page.notify_templates || ::Array(NotifyTemplateInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_notify_templates_each_item, DescribeNotifyTemplatesRequest, ::Iterator(NotifyTemplateInformation))

    def describe_opted_out_numbers_pages(input : DescribeOptedOutNumbersRequest) : ::Iterator(DescribeOptedOutNumbersResponse)
      Paginators::DescribeOptedOutNumbers.new(self, input)
    end

    define_kwargs_overload(:describe_opted_out_numbers_pages, DescribeOptedOutNumbersRequest, ::Iterator(DescribeOptedOutNumbersResponse))

    def describe_opted_out_numbers_each_item(input : DescribeOptedOutNumbersRequest) : ::Iterator(OptedOutNumberInformation)
      describe_opted_out_numbers_pages(input).flat_map do |page|
        page.opted_out_numbers || ::Array(OptedOutNumberInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_opted_out_numbers_each_item, DescribeOptedOutNumbersRequest, ::Iterator(OptedOutNumberInformation))

    def describe_opt_out_lists_pages(input : DescribeOptOutListsRequest) : ::Iterator(DescribeOptOutListsResponse)
      Paginators::DescribeOptOutLists.new(self, input)
    end

    define_kwargs_overload(:describe_opt_out_lists_pages, DescribeOptOutListsRequest, ::Iterator(DescribeOptOutListsResponse))

    def describe_opt_out_lists_each_item(input : DescribeOptOutListsRequest) : ::Iterator(OptOutListInformation)
      describe_opt_out_lists_pages(input).flat_map do |page|
        page.opt_out_lists || ::Array(OptOutListInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_opt_out_lists_each_item, DescribeOptOutListsRequest, ::Iterator(OptOutListInformation))

    def describe_phone_numbers_pages(input : DescribePhoneNumbersRequest) : ::Iterator(DescribePhoneNumbersResponse)
      Paginators::DescribePhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:describe_phone_numbers_pages, DescribePhoneNumbersRequest, ::Iterator(DescribePhoneNumbersResponse))

    def describe_phone_numbers_each_item(input : DescribePhoneNumbersRequest) : ::Iterator(PhoneNumberInformation)
      describe_phone_numbers_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(PhoneNumberInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_phone_numbers_each_item, DescribePhoneNumbersRequest, ::Iterator(PhoneNumberInformation))

    def describe_pools_pages(input : DescribePoolsRequest) : ::Iterator(DescribePoolsResponse)
      Paginators::DescribePools.new(self, input)
    end

    define_kwargs_overload(:describe_pools_pages, DescribePoolsRequest, ::Iterator(DescribePoolsResponse))

    def describe_pools_each_item(input : DescribePoolsRequest) : ::Iterator(PoolInformation)
      describe_pools_pages(input).flat_map do |page|
        page.pools || ::Array(PoolInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pools_each_item, DescribePoolsRequest, ::Iterator(PoolInformation))

    def describe_protect_configurations_pages(input : DescribeProtectConfigurationsRequest) : ::Iterator(DescribeProtectConfigurationsResponse)
      Paginators::DescribeProtectConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_protect_configurations_pages, DescribeProtectConfigurationsRequest, ::Iterator(DescribeProtectConfigurationsResponse))

    def describe_protect_configurations_each_item(input : DescribeProtectConfigurationsRequest) : ::Iterator(ProtectConfigurationInformation)
      describe_protect_configurations_pages(input).flat_map do |page|
        page.protect_configurations || ::Array(ProtectConfigurationInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_protect_configurations_each_item, DescribeProtectConfigurationsRequest, ::Iterator(ProtectConfigurationInformation))

    def describe_rcs_agent_country_launch_status_pages(input : DescribeRcsAgentCountryLaunchStatusRequest) : ::Iterator(DescribeRcsAgentCountryLaunchStatusResponse)
      Paginators::DescribeRcsAgentCountryLaunchStatus.new(self, input)
    end

    define_kwargs_overload(:describe_rcs_agent_country_launch_status_pages, DescribeRcsAgentCountryLaunchStatusRequest, ::Iterator(DescribeRcsAgentCountryLaunchStatusResponse))

    def describe_rcs_agent_country_launch_status_each_item(input : DescribeRcsAgentCountryLaunchStatusRequest) : ::Iterator(CountryLaunchStatusInformation)
      describe_rcs_agent_country_launch_status_pages(input).flat_map do |page|
        page.country_launch_status || ::Array(CountryLaunchStatusInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_rcs_agent_country_launch_status_each_item, DescribeRcsAgentCountryLaunchStatusRequest, ::Iterator(CountryLaunchStatusInformation))

    def describe_rcs_agents_pages(input : DescribeRcsAgentsRequest) : ::Iterator(DescribeRcsAgentsResponse)
      Paginators::DescribeRcsAgents.new(self, input)
    end

    define_kwargs_overload(:describe_rcs_agents_pages, DescribeRcsAgentsRequest, ::Iterator(DescribeRcsAgentsResponse))

    def describe_rcs_agents_each_item(input : DescribeRcsAgentsRequest) : ::Iterator(RcsAgentInformation)
      describe_rcs_agents_pages(input).flat_map do |page|
        page.rcs_agents || ::Array(RcsAgentInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_rcs_agents_each_item, DescribeRcsAgentsRequest, ::Iterator(RcsAgentInformation))

    def describe_registration_attachments_pages(input : DescribeRegistrationAttachmentsRequest) : ::Iterator(DescribeRegistrationAttachmentsResponse)
      Paginators::DescribeRegistrationAttachments.new(self, input)
    end

    define_kwargs_overload(:describe_registration_attachments_pages, DescribeRegistrationAttachmentsRequest, ::Iterator(DescribeRegistrationAttachmentsResponse))

    def describe_registration_attachments_each_item(input : DescribeRegistrationAttachmentsRequest) : ::Iterator(RegistrationAttachmentsInformation)
      describe_registration_attachments_pages(input).flat_map do |page|
        page.registration_attachments || ::Array(RegistrationAttachmentsInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_attachments_each_item, DescribeRegistrationAttachmentsRequest, ::Iterator(RegistrationAttachmentsInformation))

    def describe_registration_field_definitions_pages(input : DescribeRegistrationFieldDefinitionsRequest) : ::Iterator(DescribeRegistrationFieldDefinitionsResponse)
      Paginators::DescribeRegistrationFieldDefinitions.new(self, input)
    end

    define_kwargs_overload(:describe_registration_field_definitions_pages, DescribeRegistrationFieldDefinitionsRequest, ::Iterator(DescribeRegistrationFieldDefinitionsResponse))

    def describe_registration_field_definitions_each_item(input : DescribeRegistrationFieldDefinitionsRequest) : ::Iterator(RegistrationFieldDefinition)
      describe_registration_field_definitions_pages(input).flat_map do |page|
        page.registration_field_definitions || ::Array(RegistrationFieldDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_field_definitions_each_item, DescribeRegistrationFieldDefinitionsRequest, ::Iterator(RegistrationFieldDefinition))

    def describe_registration_field_values_pages(input : DescribeRegistrationFieldValuesRequest) : ::Iterator(DescribeRegistrationFieldValuesResponse)
      Paginators::DescribeRegistrationFieldValues.new(self, input)
    end

    define_kwargs_overload(:describe_registration_field_values_pages, DescribeRegistrationFieldValuesRequest, ::Iterator(DescribeRegistrationFieldValuesResponse))

    def describe_registration_field_values_each_item(input : DescribeRegistrationFieldValuesRequest) : ::Iterator(RegistrationFieldValueInformation)
      describe_registration_field_values_pages(input).flat_map do |page|
        page.registration_field_values || ::Array(RegistrationFieldValueInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_field_values_each_item, DescribeRegistrationFieldValuesRequest, ::Iterator(RegistrationFieldValueInformation))

    def describe_registrations_pages(input : DescribeRegistrationsRequest) : ::Iterator(DescribeRegistrationsResponse)
      Paginators::DescribeRegistrations.new(self, input)
    end

    define_kwargs_overload(:describe_registrations_pages, DescribeRegistrationsRequest, ::Iterator(DescribeRegistrationsResponse))

    def describe_registrations_each_item(input : DescribeRegistrationsRequest) : ::Iterator(RegistrationInformation)
      describe_registrations_pages(input).flat_map do |page|
        page.registrations || ::Array(RegistrationInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registrations_each_item, DescribeRegistrationsRequest, ::Iterator(RegistrationInformation))

    def describe_registration_section_definitions_pages(input : DescribeRegistrationSectionDefinitionsRequest) : ::Iterator(DescribeRegistrationSectionDefinitionsResponse)
      Paginators::DescribeRegistrationSectionDefinitions.new(self, input)
    end

    define_kwargs_overload(:describe_registration_section_definitions_pages, DescribeRegistrationSectionDefinitionsRequest, ::Iterator(DescribeRegistrationSectionDefinitionsResponse))

    def describe_registration_section_definitions_each_item(input : DescribeRegistrationSectionDefinitionsRequest) : ::Iterator(RegistrationSectionDefinition)
      describe_registration_section_definitions_pages(input).flat_map do |page|
        page.registration_section_definitions || ::Array(RegistrationSectionDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_section_definitions_each_item, DescribeRegistrationSectionDefinitionsRequest, ::Iterator(RegistrationSectionDefinition))

    def describe_registration_type_definitions_pages(input : DescribeRegistrationTypeDefinitionsRequest) : ::Iterator(DescribeRegistrationTypeDefinitionsResponse)
      Paginators::DescribeRegistrationTypeDefinitions.new(self, input)
    end

    define_kwargs_overload(:describe_registration_type_definitions_pages, DescribeRegistrationTypeDefinitionsRequest, ::Iterator(DescribeRegistrationTypeDefinitionsResponse))

    def describe_registration_type_definitions_each_item(input : DescribeRegistrationTypeDefinitionsRequest) : ::Iterator(RegistrationTypeDefinition)
      describe_registration_type_definitions_pages(input).flat_map do |page|
        page.registration_type_definitions || ::Array(RegistrationTypeDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_type_definitions_each_item, DescribeRegistrationTypeDefinitionsRequest, ::Iterator(RegistrationTypeDefinition))

    def describe_registration_versions_pages(input : DescribeRegistrationVersionsRequest) : ::Iterator(DescribeRegistrationVersionsResponse)
      Paginators::DescribeRegistrationVersions.new(self, input)
    end

    define_kwargs_overload(:describe_registration_versions_pages, DescribeRegistrationVersionsRequest, ::Iterator(DescribeRegistrationVersionsResponse))

    def describe_registration_versions_each_item(input : DescribeRegistrationVersionsRequest) : ::Iterator(RegistrationVersionInformation)
      describe_registration_versions_pages(input).flat_map do |page|
        page.registration_versions || ::Array(RegistrationVersionInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registration_versions_each_item, DescribeRegistrationVersionsRequest, ::Iterator(RegistrationVersionInformation))

    def describe_sender_ids_pages(input : DescribeSenderIdsRequest) : ::Iterator(DescribeSenderIdsResponse)
      Paginators::DescribeSenderIds.new(self, input)
    end

    define_kwargs_overload(:describe_sender_ids_pages, DescribeSenderIdsRequest, ::Iterator(DescribeSenderIdsResponse))

    def describe_sender_ids_each_item(input : DescribeSenderIdsRequest) : ::Iterator(SenderIdInformation)
      describe_sender_ids_pages(input).flat_map do |page|
        page.sender_ids || ::Array(SenderIdInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_sender_ids_each_item, DescribeSenderIdsRequest, ::Iterator(SenderIdInformation))

    def describe_spend_limits_pages(input : DescribeSpendLimitsRequest) : ::Iterator(DescribeSpendLimitsResponse)
      Paginators::DescribeSpendLimits.new(self, input)
    end

    define_kwargs_overload(:describe_spend_limits_pages, DescribeSpendLimitsRequest, ::Iterator(DescribeSpendLimitsResponse))

    def describe_spend_limits_each_item(input : DescribeSpendLimitsRequest) : ::Iterator(SpendLimit)
      describe_spend_limits_pages(input).flat_map do |page|
        page.spend_limits || ::Array(SpendLimit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_spend_limits_each_item, DescribeSpendLimitsRequest, ::Iterator(SpendLimit))

    def describe_verified_destination_numbers_pages(input : DescribeVerifiedDestinationNumbersRequest) : ::Iterator(DescribeVerifiedDestinationNumbersResponse)
      Paginators::DescribeVerifiedDestinationNumbers.new(self, input)
    end

    define_kwargs_overload(:describe_verified_destination_numbers_pages, DescribeVerifiedDestinationNumbersRequest, ::Iterator(DescribeVerifiedDestinationNumbersResponse))

    def describe_verified_destination_numbers_each_item(input : DescribeVerifiedDestinationNumbersRequest) : ::Iterator(VerifiedDestinationNumberInformation)
      describe_verified_destination_numbers_pages(input).flat_map do |page|
        page.verified_destination_numbers || ::Array(VerifiedDestinationNumberInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_verified_destination_numbers_each_item, DescribeVerifiedDestinationNumbersRequest, ::Iterator(VerifiedDestinationNumberInformation))

    def list_available_phone_numbers_pages(input : ListAvailablePhoneNumbersRequest) : ::Iterator(ListAvailablePhoneNumbersResponse)
      Paginators::ListAvailablePhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:list_available_phone_numbers_pages, ListAvailablePhoneNumbersRequest, ::Iterator(ListAvailablePhoneNumbersResponse))

    def list_available_phone_numbers_each_item(input : ListAvailablePhoneNumbersRequest) : ::Iterator(::String)
      list_available_phone_numbers_pages(input).flat_map do |page|
        page.available_phone_numbers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_phone_numbers_each_item, ListAvailablePhoneNumbersRequest, ::Iterator(::String))

    def list_notify_countries_pages(input : ListNotifyCountriesRequest) : ::Iterator(ListNotifyCountriesResponse)
      Paginators::ListNotifyCountries.new(self, input)
    end

    define_kwargs_overload(:list_notify_countries_pages, ListNotifyCountriesRequest, ::Iterator(ListNotifyCountriesResponse))

    def list_notify_countries_each_item(input : ListNotifyCountriesRequest) : ::Iterator(NotifyCountryInformation)
      list_notify_countries_pages(input).flat_map do |page|
        page.notify_countries || ::Array(NotifyCountryInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notify_countries_each_item, ListNotifyCountriesRequest, ::Iterator(NotifyCountryInformation))

    def list_pool_origination_identities_pages(input : ListPoolOriginationIdentitiesRequest) : ::Iterator(ListPoolOriginationIdentitiesResponse)
      Paginators::ListPoolOriginationIdentities.new(self, input)
    end

    define_kwargs_overload(:list_pool_origination_identities_pages, ListPoolOriginationIdentitiesRequest, ::Iterator(ListPoolOriginationIdentitiesResponse))

    def list_pool_origination_identities_each_item(input : ListPoolOriginationIdentitiesRequest) : ::Iterator(OriginationIdentityMetadata)
      list_pool_origination_identities_pages(input).flat_map do |page|
        page.origination_identities || ::Array(OriginationIdentityMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pool_origination_identities_each_item, ListPoolOriginationIdentitiesRequest, ::Iterator(OriginationIdentityMetadata))

    def list_protect_configuration_rule_set_number_overrides_pages(input : ListProtectConfigurationRuleSetNumberOverridesRequest) : ::Iterator(ListProtectConfigurationRuleSetNumberOverridesResponse)
      Paginators::ListProtectConfigurationRuleSetNumberOverrides.new(self, input)
    end

    define_kwargs_overload(:list_protect_configuration_rule_set_number_overrides_pages, ListProtectConfigurationRuleSetNumberOverridesRequest, ::Iterator(ListProtectConfigurationRuleSetNumberOverridesResponse))

    def list_protect_configuration_rule_set_number_overrides_each_item(input : ListProtectConfigurationRuleSetNumberOverridesRequest) : ::Iterator(ProtectConfigurationRuleSetNumberOverride)
      list_protect_configuration_rule_set_number_overrides_pages(input).flat_map do |page|
        page.rule_set_number_overrides || ::Array(ProtectConfigurationRuleSetNumberOverride?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protect_configuration_rule_set_number_overrides_each_item, ListProtectConfigurationRuleSetNumberOverridesRequest, ::Iterator(ProtectConfigurationRuleSetNumberOverride))

    def list_registration_associations_pages(input : ListRegistrationAssociationsRequest) : ::Iterator(ListRegistrationAssociationsResponse)
      Paginators::ListRegistrationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_registration_associations_pages, ListRegistrationAssociationsRequest, ::Iterator(ListRegistrationAssociationsResponse))

    def list_registration_associations_each_item(input : ListRegistrationAssociationsRequest) : ::Iterator(RegistrationAssociationMetadata)
      list_registration_associations_pages(input).flat_map do |page|
        page.registration_associations || ::Array(RegistrationAssociationMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registration_associations_each_item, ListRegistrationAssociationsRequest, ::Iterator(RegistrationAssociationMetadata))
    OPERATIONS = {
      {name: :associate_origination_identity, input: AssociateOriginationIdentityRequest, output: AssociateOriginationIdentityResponse, kind: :request},
      {name: :associate_protect_configuration, input: AssociateProtectConfigurationRequest, output: AssociateProtectConfigurationResponse, kind: :request},
      {name: :carrier_lookup, input: CarrierLookupRequest, output: CarrierLookupResponse, kind: :request},
      {name: :create_configuration_set, input: CreateConfigurationSetRequest, output: CreateConfigurationSetResponse, kind: :request},
      {name: :create_event_destination, input: CreateEventDestinationRequest, output: CreateEventDestinationResponse, kind: :request},
      {name: :create_notify_configuration, input: CreateNotifyConfigurationRequest, output: CreateNotifyConfigurationResponse, kind: :request},
      {name: :create_opt_out_list, input: CreateOptOutListRequest, output: CreateOptOutListResponse, kind: :request},
      {name: :create_pool, input: CreatePoolRequest, output: CreatePoolResponse, kind: :request},
      {name: :create_protect_configuration, input: CreateProtectConfigurationRequest, output: CreateProtectConfigurationResponse, kind: :request},
      {name: :create_rcs_agent, input: CreateRcsAgentRequest, output: CreateRcsAgentResponse, kind: :request},
      {name: :create_registration, input: CreateRegistrationRequest, output: CreateRegistrationResponse, kind: :request},
      {name: :create_registration_association, input: CreateRegistrationAssociationRequest, output: CreateRegistrationAssociationResponse, kind: :request},
      {name: :create_registration_attachment, input: CreateRegistrationAttachmentRequest, output: CreateRegistrationAttachmentResponse, kind: :request},
      {name: :create_registration_version, input: CreateRegistrationVersionRequest, output: CreateRegistrationVersionResponse, kind: :request},
      {name: :create_verified_destination_number, input: CreateVerifiedDestinationNumberRequest, output: CreateVerifiedDestinationNumberResponse, kind: :request},
      {name: :delete_account_default_protect_configuration, input: DeleteAccountDefaultProtectConfigurationRequest, output: DeleteAccountDefaultProtectConfigurationResponse, kind: :request},
      {name: :delete_configuration_set, input: DeleteConfigurationSetRequest, output: DeleteConfigurationSetResponse, kind: :request},
      {name: :delete_default_message_type, input: DeleteDefaultMessageTypeRequest, output: DeleteDefaultMessageTypeResponse, kind: :request},
      {name: :delete_default_sender_id, input: DeleteDefaultSenderIdRequest, output: DeleteDefaultSenderIdResponse, kind: :request},
      {name: :delete_event_destination, input: DeleteEventDestinationRequest, output: DeleteEventDestinationResponse, kind: :request},
      {name: :delete_keyword, input: DeleteKeywordRequest, output: DeleteKeywordResponse, kind: :request},
      {name: :delete_media_message_spend_limit_override, input: DeleteMediaMessageSpendLimitOverrideRequest, output: DeleteMediaMessageSpendLimitOverrideResponse, kind: :request},
      {name: :delete_notify_configuration, input: DeleteNotifyConfigurationRequest, output: DeleteNotifyConfigurationResponse, kind: :request},
      {name: :delete_notify_message_spend_limit_override, input: DeleteNotifyMessageSpendLimitOverrideRequest, output: DeleteNotifyMessageSpendLimitOverrideResponse, kind: :request},
      {name: :delete_opted_out_number, input: DeleteOptedOutNumberRequest, output: DeleteOptedOutNumberResponse, kind: :request},
      {name: :delete_opt_out_list, input: DeleteOptOutListRequest, output: DeleteOptOutListResponse, kind: :request},
      {name: :delete_pool, input: DeletePoolRequest, output: DeletePoolResponse, kind: :request},
      {name: :delete_protect_configuration, input: DeleteProtectConfigurationRequest, output: DeleteProtectConfigurationResponse, kind: :request},
      {name: :delete_protect_configuration_rule_set_number_override, input: DeleteProtectConfigurationRuleSetNumberOverrideRequest, output: DeleteProtectConfigurationRuleSetNumberOverrideResponse, kind: :request},
      {name: :delete_rcs_agent, input: DeleteRcsAgentRequest, output: DeleteRcsAgentResponse, kind: :request},
      {name: :delete_rcs_message_spend_limit_override, input: DeleteRcsMessageSpendLimitOverrideRequest, output: DeleteRcsMessageSpendLimitOverrideResponse, kind: :request},
      {name: :delete_registration, input: DeleteRegistrationRequest, output: DeleteRegistrationResponse, kind: :request},
      {name: :delete_registration_attachment, input: DeleteRegistrationAttachmentRequest, output: DeleteRegistrationAttachmentResponse, kind: :request},
      {name: :delete_registration_field_value, input: DeleteRegistrationFieldValueRequest, output: DeleteRegistrationFieldValueResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_text_message_spend_limit_override, input: DeleteTextMessageSpendLimitOverrideRequest, output: DeleteTextMessageSpendLimitOverrideResponse, kind: :request},
      {name: :delete_verified_destination_number, input: DeleteVerifiedDestinationNumberRequest, output: DeleteVerifiedDestinationNumberResponse, kind: :request},
      {name: :delete_voice_message_spend_limit_override, input: DeleteVoiceMessageSpendLimitOverrideRequest, output: DeleteVoiceMessageSpendLimitOverrideResponse, kind: :request},
      {name: :describe_account_attributes, input: DescribeAccountAttributesRequest, output: DescribeAccountAttributesResponse, kind: :request},
      {name: :describe_account_limits, input: DescribeAccountLimitsRequest, output: DescribeAccountLimitsResponse, kind: :request},
      {name: :describe_configuration_sets, input: DescribeConfigurationSetsRequest, output: DescribeConfigurationSetsResponse, kind: :request},
      {name: :describe_keywords, input: DescribeKeywordsRequest, output: DescribeKeywordsResponse, kind: :request},
      {name: :describe_notify_configurations, input: DescribeNotifyConfigurationsRequest, output: DescribeNotifyConfigurationsResponse, kind: :request},
      {name: :describe_notify_templates, input: DescribeNotifyTemplatesRequest, output: DescribeNotifyTemplatesResponse, kind: :request},
      {name: :describe_opted_out_numbers, input: DescribeOptedOutNumbersRequest, output: DescribeOptedOutNumbersResponse, kind: :request},
      {name: :describe_opt_out_lists, input: DescribeOptOutListsRequest, output: DescribeOptOutListsResponse, kind: :request},
      {name: :describe_phone_numbers, input: DescribePhoneNumbersRequest, output: DescribePhoneNumbersResponse, kind: :request},
      {name: :describe_pools, input: DescribePoolsRequest, output: DescribePoolsResponse, kind: :request},
      {name: :describe_protect_configurations, input: DescribeProtectConfigurationsRequest, output: DescribeProtectConfigurationsResponse, kind: :request},
      {name: :describe_rcs_agent_country_launch_status, input: DescribeRcsAgentCountryLaunchStatusRequest, output: DescribeRcsAgentCountryLaunchStatusResponse, kind: :request},
      {name: :describe_rcs_agents, input: DescribeRcsAgentsRequest, output: DescribeRcsAgentsResponse, kind: :request},
      {name: :describe_registration_attachments, input: DescribeRegistrationAttachmentsRequest, output: DescribeRegistrationAttachmentsResponse, kind: :request},
      {name: :describe_registration_field_definitions, input: DescribeRegistrationFieldDefinitionsRequest, output: DescribeRegistrationFieldDefinitionsResponse, kind: :request},
      {name: :describe_registration_field_values, input: DescribeRegistrationFieldValuesRequest, output: DescribeRegistrationFieldValuesResponse, kind: :request},
      {name: :describe_registrations, input: DescribeRegistrationsRequest, output: DescribeRegistrationsResponse, kind: :request},
      {name: :describe_registration_section_definitions, input: DescribeRegistrationSectionDefinitionsRequest, output: DescribeRegistrationSectionDefinitionsResponse, kind: :request},
      {name: :describe_registration_type_definitions, input: DescribeRegistrationTypeDefinitionsRequest, output: DescribeRegistrationTypeDefinitionsResponse, kind: :request},
      {name: :describe_registration_versions, input: DescribeRegistrationVersionsRequest, output: DescribeRegistrationVersionsResponse, kind: :request},
      {name: :describe_sender_ids, input: DescribeSenderIdsRequest, output: DescribeSenderIdsResponse, kind: :request},
      {name: :describe_spend_limits, input: DescribeSpendLimitsRequest, output: DescribeSpendLimitsResponse, kind: :request},
      {name: :describe_verified_destination_numbers, input: DescribeVerifiedDestinationNumbersRequest, output: DescribeVerifiedDestinationNumbersResponse, kind: :request},
      {name: :disassociate_origination_identity, input: DisassociateOriginationIdentityRequest, output: DisassociateOriginationIdentityResponse, kind: :request},
      {name: :disassociate_protect_configuration, input: DisassociateProtectConfigurationRequest, output: DisassociateProtectConfigurationResponse, kind: :request},
      {name: :discard_registration_version, input: DiscardRegistrationVersionRequest, output: DiscardRegistrationVersionResponse, kind: :request},
      {name: :get_protect_configuration_country_rule_set, input: GetProtectConfigurationCountryRuleSetRequest, output: GetProtectConfigurationCountryRuleSetResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_available_phone_numbers, input: ListAvailablePhoneNumbersRequest, output: ListAvailablePhoneNumbersResponse, kind: :request},
      {name: :list_notify_countries, input: ListNotifyCountriesRequest, output: ListNotifyCountriesResponse, kind: :request},
      {name: :list_pool_origination_identities, input: ListPoolOriginationIdentitiesRequest, output: ListPoolOriginationIdentitiesResponse, kind: :request},
      {name: :list_protect_configuration_rule_set_number_overrides, input: ListProtectConfigurationRuleSetNumberOverridesRequest, output: ListProtectConfigurationRuleSetNumberOverridesResponse, kind: :request},
      {name: :list_registration_associations, input: ListRegistrationAssociationsRequest, output: ListRegistrationAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_keyword, input: PutKeywordRequest, output: PutKeywordResponse, kind: :request},
      {name: :put_message_feedback, input: PutMessageFeedbackRequest, output: PutMessageFeedbackResponse, kind: :request},
      {name: :put_opted_out_number, input: PutOptedOutNumberRequest, output: PutOptedOutNumberResponse, kind: :request},
      {name: :put_protect_configuration_rule_set_number_override, input: PutProtectConfigurationRuleSetNumberOverrideRequest, output: PutProtectConfigurationRuleSetNumberOverrideResponse, kind: :request},
      {name: :put_registration_field_value, input: PutRegistrationFieldValueRequest, output: PutRegistrationFieldValueResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :release_phone_number, input: ReleasePhoneNumberRequest, output: ReleasePhoneNumberResponse, kind: :request},
      {name: :release_sender_id, input: ReleaseSenderIdRequest, output: ReleaseSenderIdResponse, kind: :request},
      {name: :request_phone_number, input: RequestPhoneNumberRequest, output: RequestPhoneNumberResponse, kind: :request},
      {name: :request_sender_id, input: RequestSenderIdRequest, output: RequestSenderIdResponse, kind: :request},
      {name: :send_destination_number_verification_code, input: SendDestinationNumberVerificationCodeRequest, output: SendDestinationNumberVerificationCodeResponse, kind: :request},
      {name: :send_media_message, input: SendMediaMessageRequest, output: SendMediaMessageResponse, kind: :request},
      {name: :send_notify_text_message, input: SendNotifyTextMessageRequest, output: SendNotifyTextMessageResponse, kind: :request},
      {name: :send_notify_voice_message, input: SendNotifyVoiceMessageRequest, output: SendNotifyVoiceMessageResponse, kind: :request},
      {name: :send_rcs_message, input: SendRcsMessageRequest, output: SendRcsMessageResponse, kind: :request},
      {name: :send_text_message, input: SendTextMessageRequest, output: SendTextMessageResponse, kind: :request},
      {name: :send_voice_message, input: SendVoiceMessageRequest, output: SendVoiceMessageResponse, kind: :request},
      {name: :set_account_default_protect_configuration, input: SetAccountDefaultProtectConfigurationRequest, output: SetAccountDefaultProtectConfigurationResponse, kind: :request},
      {name: :set_default_message_feedback_enabled, input: SetDefaultMessageFeedbackEnabledRequest, output: SetDefaultMessageFeedbackEnabledResponse, kind: :request},
      {name: :set_default_message_type, input: SetDefaultMessageTypeRequest, output: SetDefaultMessageTypeResponse, kind: :request},
      {name: :set_default_sender_id, input: SetDefaultSenderIdRequest, output: SetDefaultSenderIdResponse, kind: :request},
      {name: :set_media_message_spend_limit_override, input: SetMediaMessageSpendLimitOverrideRequest, output: SetMediaMessageSpendLimitOverrideResponse, kind: :request},
      {name: :set_notify_message_spend_limit_override, input: SetNotifyMessageSpendLimitOverrideRequest, output: SetNotifyMessageSpendLimitOverrideResponse, kind: :request},
      {name: :set_rcs_message_spend_limit_override, input: SetRcsMessageSpendLimitOverrideRequest, output: SetRcsMessageSpendLimitOverrideResponse, kind: :request},
      {name: :set_text_message_spend_limit_override, input: SetTextMessageSpendLimitOverrideRequest, output: SetTextMessageSpendLimitOverrideResponse, kind: :request},
      {name: :set_voice_message_spend_limit_override, input: SetVoiceMessageSpendLimitOverrideRequest, output: SetVoiceMessageSpendLimitOverrideResponse, kind: :request},
      {name: :submit_registration_version, input: SubmitRegistrationVersionRequest, output: SubmitRegistrationVersionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_event_destination, input: UpdateEventDestinationRequest, output: UpdateEventDestinationResponse, kind: :request},
      {name: :update_notify_configuration, input: UpdateNotifyConfigurationRequest, output: UpdateNotifyConfigurationResponse, kind: :request},
      {name: :update_phone_number, input: UpdatePhoneNumberRequest, output: UpdatePhoneNumberResponse, kind: :request},
      {name: :update_pool, input: UpdatePoolRequest, output: UpdatePoolResponse, kind: :request},
      {name: :update_protect_configuration, input: UpdateProtectConfigurationRequest, output: UpdateProtectConfigurationResponse, kind: :request},
      {name: :update_protect_configuration_country_rule_set, input: UpdateProtectConfigurationCountryRuleSetRequest, output: UpdateProtectConfigurationCountryRuleSetResponse, kind: :request},
      {name: :update_rcs_agent, input: UpdateRcsAgentRequest, output: UpdateRcsAgentResponse, kind: :request},
      {name: :update_sender_id, input: UpdateSenderIdRequest, output: UpdateSenderIdResponse, kind: :request},
      {name: :verify_destination_number, input: VerifyDestinationNumberRequest, output: VerifyDestinationNumberResponse, kind: :request},
    }
  end
end
