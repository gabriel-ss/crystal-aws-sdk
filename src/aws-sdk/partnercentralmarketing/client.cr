require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralMarketing
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSPartnerDemandGenerator", "partnercentral-marketing", config, sdk_id: "PartnerCentral Marketing")
    end

    private RETRYABLE_ERRORS_CREATESOCIALCONNECTIONAUTHORIZATIONURL  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESOCIALCONNECTIONAUTHORIZATIONURL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESOCIALCONNECTION                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESOCIALCONNECTION                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNTEMPLATE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAMPAIGNTEMPLATE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSOCIALCONNECTIONS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSOCIALCONNECTIONS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHCAMPAIGNTEMPLATES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHCAMPAIGNTEMPLATES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECAMPAIGN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECAMPAIGN                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGN                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAMPAIGN                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECAMPAIGN                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECAMPAIGN                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCAMPAIGNS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCAMPAIGNS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHCREATECAMPAIGNASSET                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHCREATECAMPAIGNASSET               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEACTIVATECAMPAIGNASSET                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DEACTIVATECAMPAIGNASSET                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGNASSET                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECAMPAIGNASSET                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNASSET                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAMPAIGNASSET                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNASSETACTIVATIONTASK          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAMPAIGNASSETACTIVATIONTASK         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNASSETEXPORTTASK              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAMPAIGNASSETEXPORTTASK             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCAMPAIGNASSETS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCAMPAIGNASSETS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCAMPAIGNASSETACTIVATIONTASK        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTCAMPAIGNASSETACTIVATIONTASK       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCAMPAIGNASSETEXPORTTASK            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTCAMPAIGNASSETEXPORTTASK           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNASSET                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECAMPAIGNASSET                    = ::Set(::String){"ThrottlingException"}
    # Creates a single-use URL the partner visits to authorize publishing on
    # a platform. Serves a first connect, connecting a further account, and
    # re-authorizing an expired one: consenting with an account that is
    # already connected re-authorizes that connection and keeps its id; any
    # other account adds a connection. Poll ListSocialConnections for the
    # outcome. Deliberately not idempotent and takes no client token: every
    # call must mint a fresh single-use URL, so replaying a cached response
    # would hand back a dead one.
    cbor_operation create_social_connection_authorization_url, "CreateSocialConnectionAuthorizationUrl", ::AWS::PartnerCentralMarketing::CreateSocialConnectionAuthorizationUrlRequest, ::AWS::PartnerCentralMarketing::CreateSocialConnectionAuthorizationUrlResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESOCIALCONNECTIONAUTHORIZATIONURL, throttling_error_codes: THROTTLING_ERRORS_CREATESOCIALCONNECTIONAUTHORIZATIONURL}

    # Revokes and deletes one social connection; other connections on the
    # same platform are untouched. Idempotent: deleting an unknown or
    # already-deleted connection succeeds rather than returning a not-found
    # error.
    cbor_operation delete_social_connection, "DeleteSocialConnection", ::AWS::PartnerCentralMarketing::DeleteSocialConnectionRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESOCIALCONNECTION, throttling_error_codes: THROTTLING_ERRORS_DELETESOCIALCONNECTION},
      idempotency_token: true

    # Retrieves full detail of one campaign template, including its ordered
    # asset templates with their field schema and layout previews.
    cbor_operation get_campaign_template, "GetCampaignTemplate", ::AWS::PartnerCentralMarketing::GetCampaignTemplateRequest, ::AWS::PartnerCentralMarketing::GetCampaignTemplateResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETCAMPAIGNTEMPLATE}

    # Lists the partner's social connections, optionally filtered by
    # platform.
    cbor_operation list_social_connections, "ListSocialConnections", ::AWS::PartnerCentralMarketing::ListSocialConnectionsRequest, ::AWS::PartnerCentralMarketing::ListSocialConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSOCIALCONNECTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSOCIALCONNECTIONS}

    # Lists the tags applied to a Partner Central Marketing resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralMarketing::ListTagsForResourceRequest, ::AWS::PartnerCentralMarketing::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Searches and browses the AWS-authored campaign template catalog. With
    # no SearchText it returns the whole catalog in the default order, so
    # browse and keyword search share one shape; GetCampaignTemplate reads
    # one template.
    cbor_operation search_campaign_templates, "SearchCampaignTemplates", ::AWS::PartnerCentralMarketing::SearchCampaignTemplatesRequest, ::AWS::PartnerCentralMarketing::SearchCampaignTemplatesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHCAMPAIGNTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_SEARCHCAMPAIGNTEMPLATES}

    # Adds or replaces tags on a Partner Central Marketing resource.
    #
    # Idempotent: applying a tag that is already present with the same value
    # is a no-op, and supplying a key that already exists replaces its
    # value.
    cbor_operation tag_resource, "TagResource", ::AWS::PartnerCentralMarketing::TagResourceRequest, ::AWS::PartnerCentralMarketing::TagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a Partner Central Marketing resource.
    #
    # Idempotent: removing a key that is not present succeeds.
    cbor_operation untag_resource, "UntagResource", ::AWS::PartnerCentralMarketing::UntagResourceRequest, ::AWS::PartnerCentralMarketing::UntagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a new marketing campaign.
    #
    # Returns the identity of the new campaign, not the campaign. Growing a
    # response is backward compatible and shrinking one is not, and the
    # caller's next step is a `GetCampaign` anyway — a write that supplies
    # an audience cannot report its scan verdict, because that is decided
    # after it commits.
    cbor_operation create_campaign, "CreateCampaign", ::AWS::PartnerCentralMarketing::CreateCampaignRequest, ::AWS::PartnerCentralMarketing::CreateCampaignResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAMPAIGN, throttling_error_codes: THROTTLING_ERRORS_CREATECAMPAIGN},
      idempotency_token: true

    # Retrieves a campaign by its identifier.
    cbor_operation get_campaign, "GetCampaign", ::AWS::PartnerCentralMarketing::GetCampaignRequest, ::AWS::PartnerCentralMarketing::GetCampaignResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGN, throttling_error_codes: THROTTLING_ERRORS_GETCAMPAIGN}

    # Edits a campaign in place.
    #
    # Partial update: an omitted field is left unchanged, which is the
    # standard meaning of an `Update` verb — a full replacement would be a
    # `Put`. Change-only, with no way to clear a field back to empty,
    # because the campaign's file members cannot round-trip: they are
    # written as an `s3://` reference and read back as a URL or as metadata,
    # so a replacement payload could not resend an unchanged recipient list
    # without re-uploading it.
    #
    # Refused while an activation task runs
    # (`CAMPAIGN_ACTIVATION_IN_PROGRESS`) and once the campaign is completed
    # (`CAMPAIGN_COMPLETED`, the UTC date is after its `EndOn`).
    #
    # Last-writer-wins, with no concurrency token: this is low-contention
    # metadata owned by one partner.
    cbor_operation update_campaign, "UpdateCampaign", ::AWS::PartnerCentralMarketing::UpdateCampaignRequest, ::AWS::PartnerCentralMarketing::UpdateCampaignResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGN, throttling_error_codes: THROTTLING_ERRORS_UPDATECAMPAIGN},
      idempotency_token: true

    # Permanently deletes a campaign, its assets and their stored files.
    #
    # A hard delete with no undo: the campaign leaves ListCampaigns and
    # every read of it returns ResourceNotFoundException. Its tags are
    # removed with it.
    #
    # Refused with ConflictException while the campaign has a live asset
    # (`CAMPAIGN_HAS_ACTIVE_ASSETS`), because deleting the record would
    # orphan what the delivery platform still serves or sends: deactivate
    # those assets first. Also refused while an activation task is running
    # (`CAMPAIGN_ACTIVATION_IN_PROGRESS`). A completed campaign can be
    # deleted.
    #
    # Idempotent in effect: deleting a campaign that is already gone returns
    # ResourceNotFoundException, and nothing is left behind by a retry.
    cbor_operation delete_campaign, "DeleteCampaign", ::AWS::PartnerCentralMarketing::DeleteCampaignRequest, nil, return_type: Nil,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGN, throttling_error_codes: THROTTLING_ERRORS_DELETECAMPAIGN}

    # Lists campaigns with optional filters and pagination.
    cbor_operation list_campaigns, "ListCampaigns", ::AWS::PartnerCentralMarketing::ListCampaignsRequest, ::AWS::PartnerCentralMarketing::ListCampaignsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAMPAIGNS, throttling_error_codes: THROTTLING_ERRORS_LISTCAMPAIGNS}

    # Instantiates one or more of the campaign template's blueprints as
    # assets of this campaign.
    #
    # The only asset-create operation: DG-038 deleted the singular
    # CreateCampaignAsset, and AWS Batch Operations makes exposing a
    # singular alongside a batch optional ("which MAY actually be exposed in
    # addition"). It also replaced kit instantiation -- CreateCampaign
    # creates zero assets, so this is the only path by which an asset comes
    # into existence.
    #
    # Errors here are whole-request only, and nothing is written when one is
    # thrown. Per-entry failures ride in the response's `Errors` list with a
    # 200. ServiceQuotaExceededException is deliberately absent: a campaign
    # holds at most one asset per blueprint (I-15), so the ceiling is the
    # size of the bound kit and a request of unique valid entries cannot
    # exceed it.
    cbor_operation batch_create_campaign_asset, "BatchCreateCampaignAsset", ::AWS::PartnerCentralMarketing::BatchCreateCampaignAssetRequest, ::AWS::PartnerCentralMarketing::BatchCreateCampaignAssetResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHCREATECAMPAIGNASSET, throttling_error_codes: THROTTLING_ERRORS_BATCHCREATECAMPAIGNASSET}

    # Stops a live campaign asset: an email's scheduled send is withdrawn, a
    # social post is removed before it publishes. On a completed campaign,
    # it also removes a published document, banner or landing page.
    #
    # Synchronous, and safe to repeat. Does not delete the asset record, so
    # a stopped email or social post can be started again.
    #
    # Not every asset can be stopped, and the reasons differ in kind. An
    # email that has begun sending **cannot** be recalled: the send is gone.
    # A document, a banner or a landing page is **refused** with
    # `ASSET_NOT_DEACTIVATABLE` until the campaign has completed (the UTC
    # date is after its `EndOn`). Until then the partner fixes one in place
    # by updating it and activating it again, which keeps its URL, so every
    # email that already linked to it keeps working.
    #
    # Once the campaign has completed, the removal is permanent, because a
    # completed campaign can't activate anything again:
    #
    # - A document's published PDF is deleted. Its URL stops serving within
    #   about a
    #   minute (the CDN revalidates), and `PublicUrl` is no longer returned. Anything
    #   that linked to it, such as a landing page's download button or a sent email,
    #   reaches an error page. The export still contains the document.
    # - A banner's or landing page's published object is taken down at the
    #   delivery
    #   platform, and the images the partner put on it are deleted. A landing page
    #   stops capturing leads, and its `PublicUrl` is no longer returned. A partner
    #   site that embedded a banner shows nothing there. The platform's own CDN can
    #   keep serving a copy a visitor already cached, which collects nothing.
    #
    # A landing page and a document it links to can be removed in either
    # order.
    cbor_operation deactivate_campaign_asset, "DeactivateCampaignAsset", ::AWS::PartnerCentralMarketing::DeactivateCampaignAssetRequest, ::AWS::PartnerCentralMarketing::DeactivateCampaignAssetResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEACTIVATECAMPAIGNASSET, throttling_error_codes: THROTTLING_ERRORS_DEACTIVATECAMPAIGNASSET}

    # Permanently deletes a campaign asset.
    cbor_operation delete_campaign_asset, "DeleteCampaignAsset", ::AWS::PartnerCentralMarketing::DeleteCampaignAssetRequest, nil, return_type: Nil,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGNASSET, throttling_error_codes: THROTTLING_ERRORS_DELETECAMPAIGNASSET}

    # Retrieves an asset by its identifier.
    cbor_operation get_campaign_asset, "GetCampaignAsset", ::AWS::PartnerCentralMarketing::GetCampaignAssetRequest, ::AWS::PartnerCentralMarketing::GetCampaignAssetResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNASSET, throttling_error_codes: THROTTLING_ERRORS_GETCAMPAIGNASSET}

    # Reads a campaign's current activation task.
    #
    # Keyed on the **campaign**, with no task identifier, because a campaign
    # has at most one activation task: runs are serialised, so there is no
    # collection to address into. The caller always holds the task id
    # anyway, because Start returned it — the id is a correlation value,
    # not an address.
    #
    # Returns the campaign's most recent task. A new task overwrites the
    # previous one, so this is not a history: the durable per-asset record
    # is on the assets themselves. Returns ResourceNotFoundException when
    # the campaign has never had a task, or when its last one has expired.
    cbor_operation get_campaign_asset_activation_task, "GetCampaignAssetActivationTask", ::AWS::PartnerCentralMarketing::GetCampaignAssetActivationTaskRequest, ::AWS::PartnerCentralMarketing::GetCampaignAssetActivationTaskResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNASSETACTIVATIONTASK, throttling_error_codes: THROTTLING_ERRORS_GETCAMPAIGNASSETACTIVATIONTASK}

    # Retrieves a campaign asset export task by its identifier, reporting
    # its status and, when the task is COMPLETED, a freshly minted
    # short-lived presigned URL for downloading the ZIP archive.
    #
    # The download URL is minted on each call and is valid for at most 15
    # minutes; clients should download promptly rather than caching it. When
    # the task has FAILED, FailureReason explains why. Poll this operation
    # (roughly every 2-5 seconds) until the task reaches a terminal state.
    cbor_operation get_campaign_asset_export_task, "GetCampaignAssetExportTask", ::AWS::PartnerCentralMarketing::GetCampaignAssetExportTaskRequest, ::AWS::PartnerCentralMarketing::GetCampaignAssetExportTaskResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNASSETEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_GETCAMPAIGNASSETEXPORTTASK}

    # Lists assets for a campaign with pagination.
    cbor_operation list_campaign_assets, "ListCampaignAssets", ::AWS::PartnerCentralMarketing::ListCampaignAssetsRequest, ::AWS::PartnerCentralMarketing::ListCampaignAssetsResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAMPAIGNASSETS, throttling_error_codes: THROTTLING_ERRORS_LISTCAMPAIGNASSETS}

    # Activates 1–25 of a campaign's assets as one ordered unit, and
    # returns a task to poll.
    #
    # Takes a **list** because the service owns the ordering. Assets link to
    # one another by URL — an email's call-to-action carries the landing
    # page's URL, the landing page's download field carries the document's
    # — and a URL does not exist until the asset it points at is
    # activated. Those edges are derived by the service from the campaign's
    # pinned template, so reconstructing and topologically sorting them is
    # work the service has already done, and getting it wrong arms an email
    # with a dead link. Name every asset you want live and the service
    # sequences them; "activate everything" is the list with every id in it,
    # which ListCampaignAssets already gave you.
    #
    # Asynchronous, because activating an asset installs or arms behaviour
    # that runs later and an email activation bulk-loads its audience into
    # the delivery platform. Everything decidable **without** a write to the
    # delivery platform is evaluated before this returns; everything else
    # lands on the task.
    #
    # A refusal that applies to one asset does not fail the request: that
    # asset is on the task already FAILED, with its reason, and the rest
    # run. A refusal that applies to the whole request — a malformed list,
    # an unknown campaign, another task already running on this campaign,
    # this service's service-linked role being deleted (ConflictException
    # `SERVICE_LINKED_ROLE_DELETION_IN_PROGRESS`), a campaign setting an
    # asset in the request needs (ValidationException
    # `CAMPAIGN_INCOMPLETE`), a campaign sender that no longer passes
    # `CreateCampaign`'s sender rules while the request names an email
    # (ValidationException with no `FieldList`, whose message ends with one
    # `Reason: ` token per failed rule: `PATTERN_MISMATCH`,
    # `SENDER_DOMAIN_NOT_ALLIANCE_LEAD`, or `SENDER_DOMAIN_DKIM_MISSING`
    # and/or `SENDER_DOMAIN_DMARC_MISSING`) — is thrown, and nothing
    # starts.
    #
    # One task runs on a campaign at a time. A second concurrent call is
    # refused with ConflictException / CAMPAIGN_ACTIVATION_IN_PROGRESS,
    # whose `ResourceId` names the task already holding the campaign. Two
    # tasks over *disjoint* asset sets are refused too: the guard is
    # deliberately campaign-wide, because overlapping runs made the
    # per-asset status misleading rather than merely contended.
    cbor_operation start_campaign_asset_activation_task, "StartCampaignAssetActivationTask", ::AWS::PartnerCentralMarketing::StartCampaignAssetActivationTaskRequest, ::AWS::PartnerCentralMarketing::StartCampaignAssetActivationTaskResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCAMPAIGNASSETACTIVATIONTASK, throttling_error_codes: THROTTLING_ERRORS_STARTCAMPAIGNASSETACTIVATIONTASK},
      idempotency_token: true

    # Starts an asynchronous task that packages a campaign's assets into a
    # single downloadable ZIP archive.
    #
    # Fire-and-return: the campaign is validated (it must exist and not be
    # cancelled), a task record is persisted, an asynchronous execution is
    # started, and the task id is returned with status IN_PROGRESS. This
    # operation does not inspect assets — all resolution, exclusion, and
    # failure are determined by the execution and surfaced only by
    # GetCampaignAssetExportTask.
    #
    # Every campaign is exportable, including one never activated, because
    # renderable assets are composed on demand at export time rather than
    # requiring finished, launched deliverables.
    cbor_operation start_campaign_asset_export_task, "StartCampaignAssetExportTask", ::AWS::PartnerCentralMarketing::StartCampaignAssetExportTaskRequest, ::AWS::PartnerCentralMarketing::StartCampaignAssetExportTaskResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCAMPAIGNASSETEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_STARTCAMPAIGNASSETEXPORTTASK},
      idempotency_token: true

    # Updates an asset's field values, layout or send time. Refused with
    # `ConflictException` while the campaign's running activation task still
    # owns the asset (`ASSET_START_IN_PROGRESS`), and for a live email or
    # social post (`ASSET_ALREADY_ACTIVE`): deactivate it first.
    cbor_operation update_campaign_asset, "UpdateCampaignAsset", ::AWS::PartnerCentralMarketing::UpdateCampaignAssetRequest, ::AWS::PartnerCentralMarketing::UpdateCampaignAssetResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNASSET, throttling_error_codes: THROTTLING_ERRORS_UPDATECAMPAIGNASSET},
      idempotency_token: true

    def list_social_connections_pages(input : ListSocialConnectionsRequest) : ::Iterator(ListSocialConnectionsResponse)
      Paginators::ListSocialConnections.new(self, input)
    end

    define_kwargs_overload(:list_social_connections_pages, ListSocialConnectionsRequest, ::Iterator(ListSocialConnectionsResponse))

    def list_social_connections_each_item(input : ListSocialConnectionsRequest) : ::Iterator(SocialConnectionSummary)
      list_social_connections_pages(input).flat_map do |page|
        page.items || ::Array(SocialConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_social_connections_each_item, ListSocialConnectionsRequest, ::Iterator(SocialConnectionSummary))

    def search_campaign_templates_pages(input : SearchCampaignTemplatesRequest) : ::Iterator(SearchCampaignTemplatesResponse)
      Paginators::SearchCampaignTemplates.new(self, input)
    end

    define_kwargs_overload(:search_campaign_templates_pages, SearchCampaignTemplatesRequest, ::Iterator(SearchCampaignTemplatesResponse))

    def search_campaign_templates_each_item(input : SearchCampaignTemplatesRequest) : ::Iterator(CampaignTemplateSummary)
      search_campaign_templates_pages(input).flat_map do |page|
        page.campaign_templates || ::Array(CampaignTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_campaign_templates_each_item, SearchCampaignTemplatesRequest, ::Iterator(CampaignTemplateSummary))

    def list_campaigns_pages(input : ListCampaignsRequest) : ::Iterator(ListCampaignsResponse)
      Paginators::ListCampaigns.new(self, input)
    end

    define_kwargs_overload(:list_campaigns_pages, ListCampaignsRequest, ::Iterator(ListCampaignsResponse))

    def list_campaigns_each_item(input : ListCampaignsRequest) : ::Iterator(CampaignSummary)
      list_campaigns_pages(input).flat_map do |page|
        page.items || ::Array(CampaignSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_campaigns_each_item, ListCampaignsRequest, ::Iterator(CampaignSummary))

    def list_campaign_assets_pages(input : ListCampaignAssetsRequest) : ::Iterator(ListCampaignAssetsResponse)
      Paginators::ListCampaignAssets.new(self, input)
    end

    define_kwargs_overload(:list_campaign_assets_pages, ListCampaignAssetsRequest, ::Iterator(ListCampaignAssetsResponse))

    def list_campaign_assets_each_item(input : ListCampaignAssetsRequest) : ::Iterator(CampaignAssetSummary)
      list_campaign_assets_pages(input).flat_map do |page|
        page.items || ::Array(CampaignAssetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_campaign_assets_each_item, ListCampaignAssetsRequest, ::Iterator(CampaignAssetSummary))
    OPERATIONS = {
      {name: :create_social_connection_authorization_url, input: CreateSocialConnectionAuthorizationUrlRequest, output: CreateSocialConnectionAuthorizationUrlResponse, kind: :request},
      {name: :delete_social_connection, input: DeleteSocialConnectionRequest, output: Nil, kind: :request},
      {name: :get_campaign_template, input: GetCampaignTemplateRequest, output: GetCampaignTemplateResponse, kind: :request},
      {name: :list_social_connections, input: ListSocialConnectionsRequest, output: ListSocialConnectionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search_campaign_templates, input: SearchCampaignTemplatesRequest, output: SearchCampaignTemplatesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :get_campaign, input: GetCampaignRequest, output: GetCampaignResponse, kind: :request},
      {name: :update_campaign, input: UpdateCampaignRequest, output: UpdateCampaignResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: Nil, kind: :request},
      {name: :list_campaigns, input: ListCampaignsRequest, output: ListCampaignsResponse, kind: :request},
      {name: :batch_create_campaign_asset, input: BatchCreateCampaignAssetRequest, output: BatchCreateCampaignAssetResponse, kind: :request},
      {name: :deactivate_campaign_asset, input: DeactivateCampaignAssetRequest, output: DeactivateCampaignAssetResponse, kind: :request},
      {name: :delete_campaign_asset, input: DeleteCampaignAssetRequest, output: Nil, kind: :request},
      {name: :get_campaign_asset, input: GetCampaignAssetRequest, output: GetCampaignAssetResponse, kind: :request},
      {name: :get_campaign_asset_activation_task, input: GetCampaignAssetActivationTaskRequest, output: GetCampaignAssetActivationTaskResponse, kind: :request},
      {name: :get_campaign_asset_export_task, input: GetCampaignAssetExportTaskRequest, output: GetCampaignAssetExportTaskResponse, kind: :request},
      {name: :list_campaign_assets, input: ListCampaignAssetsRequest, output: ListCampaignAssetsResponse, kind: :request},
      {name: :start_campaign_asset_activation_task, input: StartCampaignAssetActivationTaskRequest, output: StartCampaignAssetActivationTaskResponse, kind: :request},
      {name: :start_campaign_asset_export_task, input: StartCampaignAssetExportTaskRequest, output: StartCampaignAssetExportTaskResponse, kind: :request},
      {name: :update_campaign_asset, input: UpdateCampaignAssetRequest, output: UpdateCampaignAssetResponse, kind: :request},
    }
  end
end
