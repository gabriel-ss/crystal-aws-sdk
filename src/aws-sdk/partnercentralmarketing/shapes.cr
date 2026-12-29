require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralMarketing
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # Why the caller was refused, when the refusal is about the caller's
    # Partner Central state rather than IAM.
    member reason : (AWS::PartnerCentralMarketing::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralMarketing::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  #
  # An IAM denial carries no `Reason`. A refusal for the caller's Partner
  # Central state carries one, so a client tells the two apart by its
  # presence.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Why an `AccessDeniedException` was raised, when it isn't IAM's.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {IncompatibleBenefitAwsPartnerState, "INCOMPATIBLE_BENEFIT_AWS_PARTNER_STATE", "The caller's AWS account holds no active AWS Partner benefit for the\nrequest's catalog. Register as an AWS Partner, or contact AWS Partner\nCentral Support."},
  )

  # One thing that must be fixed before activation.
  class ActivationIssue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # What is wrong. Branch on this, not on `Message`.
    member code : (AWS::PartnerCentralMarketing::CampaignAssetStateReason | ::String), "Code", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetStateReason, required: true

    # **Required.**
    # A description for display. Don't parse it.
    member message : ::String, "Message", required: true

    # The asset field to fix. Present for asset-level issues, except
    # `SEND_MODE_MISSING` and a `CONTENT_REJECTED` that refused the asset's
    # text as a whole rather than one field.
    member field_id : ::String, "FieldId"

    # The `UpdateCampaign` member to set. Present for campaign-level issues.
    member campaign_setting : (AWS::PartnerCentralMarketing::CampaignSetting | ::String), "CampaignSetting", converter: AWS::PartnerCentralMarketing::Converters::CampaignSetting

    # The partner-profile value to set or shorten, in AWS Partner Central,
    # or the derived value whose input it is. Present on
    # `PARTNER_PROFILE_FIELD_MISSING` and
    # `PARTNER_PROFILE_FIELD_DOES_NOT_FIT`.
    member partner_profile_field : (AWS::PartnerCentralMarketing::PartnerProfileField | ::String), "PartnerProfileField", converter: AWS::PartnerCentralMarketing::Converters::PartnerProfileField

    # The assets this campaign-level issue blocks.
    member affected_asset_ids : ::Array(::String), "AffectedAssetIds"

    define_shape_methods
  end

  # A language a campaign is written and typeset in, as a BCP 47 tag.
  #
  # A closed set rather than a free string: each value is one DG can render,
  # and a document needs a font for it, so a tag outside the set could not
  # be honoured.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::AssetLanguage, AssetLanguage,
    {En, "en", ""},
    {Es, "es", ""},
    {Es419, "es-419", ""},
    {Fr, "fr", ""},
    {De, "de", ""},
    {It, "it", ""},
    {PtBr, "pt-BR", ""},
    {Id, "id", ""},
    {Tr, "tr", ""},
    {Ja, "ja", ""},
    {Ko, "ko", ""},
    {ZhHans, "zh-Hans", ""},
    {ZhHant, "zh-Hant", ""},
    {Ar, "ar", ""},
  )

  # An `AssetLink` field's constraints.
  class AssetLinkFieldType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The category of asset the field may name. The value must be an asset
    # of this category on the same campaign; list the candidates with
    # `ListCampaignAssets`.
    member category : (AWS::PartnerCentralMarketing::CampaignAssetCategory | ::String), "Category", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetCategory, required: true

    # The text field on the same asset whose copy names the linked asset,
    # such as the "Solution Brief" in "Your Solution Brief is ready to
    # download!". When the partner picks an asset, fill this field with the
    # picked asset's `LinkLabel`, in a preview and in the same save, unless
    # the partner has edited it. The field stays editable. The service does
    # the same when a save changes the link without setting this field and
    # the partner has never written it.
    member label_field_id : ::String, "LabelFieldId"

    define_shape_methods
  end

  # How the most recent attempt at something ended.
  #
  # `Status` rather than `State` because each of these describes the
  # progress of a process — an edit, a hand-over to the delivery platform
  # — rather than a resource's lifecycle. The resource's lifecycle is
  # `State`, and it is a separate member.
  #
  # Named for the attempt — *how did the last attempt at this end?* —
  # and not for the thing attempted, so a second attempt axis can share it
  # rather than copy it.
  #
  # A member of this type is **omitted before the first attempt**: absence
  # means "never tried", which is a third answer and not a fourth value.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::AttemptStatus, AttemptStatus,
    {InProgress, "IN_PROGRESS", "The attempt is still running, or its outcome is not yet known. Nothing to\nact on; wait."},
    {Succeeded, "SUCCEEDED", "The attempt completed and did what it set out to do."},
    {Failed, "FAILED", "The attempt did not succeed. A state reason says why, and whether retrying\nas-is is enough."},
  )

  # One blueprint to instantiate.
  #
  # Carries nothing but the blueprint's identity, and that is the point
  # rather than a saving: category, name, FileFormat and platform are all
  # derived from the named blueprint, so no caller has a member with which
  # to contradict the pinned schema (asset design section 3.1).
  #
  # There is deliberately no per-entry ClientToken. AWS Batch Operations
  # requires a *request identifier* per entry -- "a request identifier CAN
  # either be a resource identifier or a client idempotency token" -- and
  # SourceAssetTemplateIdentifier is a resource identifier, unique across
  # entries and echoed in this entry's error. Idempotency is structural
  # rather than token-based: an asset id is derived from (CampaignId,
  # SourceAssetTemplateId), so a replayed entry resolves to the same asset
  # (I-16).
  class BatchCreateCampaignAssetEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset template to instantiate, as returned by GetCampaignTemplate
    # in CampaignTemplate.AssetTemplates[].id.
    #
    # Must belong to the campaign's own campaign template. An asset's
    # editable field schema is copied from this blueprint at creation and
    # pinned, so an asset without one could be neither validated on update
    # nor made live.
    #
    # Also this entry's request identifier: it MUST be unique across the
    # request's entries, since a campaign holds at most one asset per
    # blueprint (I-15) and two entries naming the same blueprint could not
    # both succeed.
    member source_asset_template_identifier : ::String, "SourceAssetTemplateIdentifier", required: true

    define_shape_methods
  end

  # Why one entry could not be instantiated.
  class BatchCreateCampaignAssetError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The failing entry's request identifier, so a caller can match this
    # error to the entry it sent.
    member source_asset_template_id : ::String, "SourceAssetTemplateId", required: true

    # **Required.**
    # Error code -- ResourceNotFoundException when the blueprint is not on
    # the campaign's bound template, InternalServerException otherwise.
    # Throttling never appears here: DG throttles per operation, so a
    # throttle fails the whole batch.
    member code : ::String, "Code", required: true

    # **Required.**
    # Human-readable cause.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # Input for BatchCreateCampaignAsset operation.
  #
  # DG-038: replaces CreateCampaignAssetRequest. Selecting assets is a set
  # decision -- a partner picks which of the bound campaign template's
  # blueprints this campaign will carry -- so the operation takes a list of
  # entries and there is no singular create. "Add the blueprint I skipped"
  # is a batch of one.
  class BatchCreateCampaignAssetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The blueprints to instantiate, one entry each.
    member entries : ::Array(AWS::PartnerCentralMarketing::BatchCreateCampaignAssetEntry), "Entries", required: true

    define_shape_methods
  end

  # Output for BatchCreateCampaignAsset.
  #
  # Per-entry, per AWS Batch Operations. `Errors` is required and is empty
  # rather than absent on a fully successful call; `Successful` is the
  # success list the standard makes optional, and DG returns it because a
  # client otherwise cannot learn the ids that were created.
  #
  # Status is 200 whenever entries were processed individually -- including
  # when every entry failed, since the batch itself succeeded and the
  # entries did not. A 4xx means the batch could not be attempted as a whole
  # and nothing was written.
  #
  # A partial batch is a real state and the recovery is to re-send the same
  # entry list: an entry is idempotent by identity (I-15/I-16), so what
  # landed no-ops and what did not gets created. An already-existing asset
  # is therefore a `Successful` row, not an error -- were it an error, a
  # client looping until `Errors` is empty would never terminate.
  class BatchCreateCampaignAssetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One entry per blueprint that could not be instantiated. Empty, never
    # absent, when all entries succeeded.
    member errors : ::Array(AWS::PartnerCentralMarketing::BatchCreateCampaignAssetError), "Errors", required: true

    # One entry per asset that exists as a result of this call, whether
    # created here or already present.
    member successful : ::Array(AWS::PartnerCentralMarketing::BatchCreateCampaignAssetResult), "Successful"

    define_shape_methods
  end

  # One asset that exists as a result of this call.
  class BatchCreateCampaignAssetResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The entry's request identifier.
    member source_asset_template_id : ::String, "SourceAssetTemplateId", required: true

    # **Required.**
    # The asset's identifier, derived from (CampaignId,
    # SourceAssetTemplateId) rather than minted, so the same entry always
    # resolves to the same id.
    member id : ::String, "Id", required: true

    # For a multi-layout blueprint, the asset's layout options, so a client
    # can render the first layout picker without reading each asset back.
    # Nothing is selected at creation. Absent for a single-layout blueprint.
    member layout : AWS::PartnerCentralMarketing::CampaignAssetLayout, "Layout"

    define_shape_methods
  end

  # A marketing campaign resource.
  class Campaign
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign identifier.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # The campaign ARN.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The campaign's state, derived on every read from `EndOn` and its
    # assets. See `CampaignState`.
    member state : (AWS::PartnerCentralMarketing::CampaignState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignState, required: true

    # **Required.**
    # Campaign settings that must be set before the assets listed in each
    # issue can be activated. Empty when nothing is missing.
    #
    # Each issue names the setting in `CampaignSetting` — set it with
    # `UpdateCampaign` — or the profile value in `PartnerProfileField` —
    # set it in Partner Central — and the assets it blocks in
    # `AffectedAssetIds`. `StartCampaignAssetActivationTask` refuses with
    # `ValidationException` (`CAMPAIGN_INCOMPLETE`) while a requested asset
    # is affected.
    member activation_issues : ::Array(AWS::PartnerCentralMarketing::ActivationIssue), "ActivationIssues", required: true

    # The campaign template this campaign draws its assets from. Set at
    # create, immutable.
    member campaign_template_id : ::String, "CampaignTemplateId"

    # The language the campaign's assets are written and typeset in: its
    # template's `LanguageCode`, set at create. To work in another language,
    # create the campaign from that language's template.
    member language : (AWS::PartnerCentralMarketing::AssetLanguage | ::String), "Language", converter: AWS::PartnerCentralMarketing::Converters::AssetLanguage

    # The partner's branding — display name, website and logo — from
    # their AWS Partner Central profile, rendered onto every asset of this
    # campaign. Read-only here: the partner edits it in Partner Central, and
    # the next activation or export uses the change. Absent only when the
    # partner has no profile.
    member partner_profile : AWS::PartnerCentralMarketing::PartnerProfileBranding, "PartnerProfile"

    # The address the campaign's emails are sent from. Absent until one is
    # set.
    member sender_email : ::String, "SenderEmail"

    # The URL of the partner's privacy policy. Absent until one is set.
    member privacy_policy_url : ::String, "PrivacyPolicyUrl"

    # The partner's postal address. Absent until one is set.
    member partner_address : ::String, "PartnerAddress"

    # The partner's badge. Absent until one is set, and every badge slot
    # shows the Standalone AWS Partner badge while the partner's primary AWS
    # Partner path is at stage Validated or Differentiated. Below that, no
    # badge is shown.
    member partner_badge : AWS::PartnerCentralMarketing::PartnerBadgeDetail, "PartnerBadge"

    # The attached recipient list — metadata only. There is no read path
    # for the addresses.
    member email_target : AWS::PartnerCentralMarketing::EmailTargetDetail, "EmailTarget"

    # The engagement groups set by `CreateCampaign` / `UpdateCampaign`.
    # Absent until set. Resolved to recipients at Start, where the stage
    # can.
    member email_target_engagement_group_ids : ::Array(::String), "EmailTargetEngagementGroupIds"

    # The account the campaign's social posts publish from, per platform, as
    # set by `UpdateCampaign`. Absent until one is set.
    #
    # Needed only for a platform where you hold two or more connections.
    # With none set, a post uses your one connection on its platform, and
    # fails `SOCIAL_CONNECTION_NOT_CHOSEN` when you hold several. A choice
    # that no longer names a connection on its platform fails
    # `SOCIAL_CONNECTION_MISSING`. Join with `ListSocialConnections` for
    # each connection's status.
    member social_connections : ::Hash((AWS::PartnerCentralMarketing::Platform | ::String), ::Array(::String)), "SocialConnections", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralMarketing::Platform, AWS::JSON::IdentityConverter(::Array(::String)))

    # What the partner expects the campaign to cost.
    member estimated_budget : AWS::PartnerCentralMarketing::MonetaryValue, "EstimatedBudget"

    # The campaign's total budget.
    member total_budget : AWS::PartnerCentralMarketing::MonetaryValue, "TotalBudget"

    # Target audience configuration.
    member target_audience : AWS::PartnerCentralMarketing::TargetAudience, "TargetAudience"

    # The first day of the campaign's run window.
    member start_on : ::String, "StartOn"

    # The last day of the campaign's run window.
    member end_on : ::String, "EndOn"

    # Creation timestamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Last update timestamp.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign_id="
      @campaign_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", activation_issues="
      @activation_issues.inspect(io)
      io << ", campaign_template_id="
      @campaign_template_id.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", partner_profile="
      @partner_profile.inspect(io)
      io << ", sender_email="
      io << "[REDACTED]"
      io << ", privacy_policy_url="
      @privacy_policy_url.inspect(io)
      io << ", partner_address="
      io << "[REDACTED]"
      io << ", partner_badge="
      @partner_badge.inspect(io)
      io << ", email_target="
      @email_target.inspect(io)
      io << ", email_target_engagement_group_ids="
      @email_target_engagement_group_ids.inspect(io)
      io << ", social_connections="
      @social_connections.inspect(io)
      io << ", estimated_budget="
      @estimated_budget.inspect(io)
      io << ", total_budget="
      @total_budget.inspect(io)
      io << ", target_audience="
      @target_audience.inspect(io)
      io << ", start_on="
      @start_on.inspect(io)
      io << ", end_on="
      @end_on.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # A marketing asset resource within a campaign.
  class CampaignAsset
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The campaign identifier.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # The asset category.
    member category : (AWS::PartnerCentralMarketing::CampaignAssetCategory | ::String), "Category", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetCategory, required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # Whether the asset is live.
    #
    # Reports current truth only, and nothing else on this shape overrides
    # it. During an *initial* publication it stays INACTIVE until the
    # delivery platform holds the object; during a *re*-publication it stays
    # ACTIVE, because the previously published content is still serving.
    #
    # A stopped asset and one never started both read INACTIVE;
    # `LastActivationStatus` tells them apart, because a stop does not
    # change how the last activation went — stopped is INACTIVE with that
    # member `SUCCEEDED`, never started is INACTIVE with it absent.
    #
    # An update never moves this member.
    member state : (AWS::PartnerCentralMarketing::CampaignAssetState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetState, required: true

    # **Required.**
    # What must be fixed on this asset before it can be activated. Empty
    # when the asset is ready.
    #
    # Issues don't block saving: an asset can be saved incomplete and fixed
    # over several updates. `StartCampaignAssetActivationTask` refuses an
    # asset that still has issues: an issue blocks activation when only an
    # edit to the asset can change the outcome. Most issues name the field
    # to fix in `FieldId`. Fix it with `UpdateCampaignAsset`, then read this
    # list again.
    #
    # Besides the issues computed from the asset's content, the list carries
    # what the last activation found: `CONTENT_REJECTED` and
    # `PARTNER_IMAGE_REJECTED` when moderation refused a field. Editing that
    # field removes its issue. A `CONTENT_REJECTED` without a `FieldId`
    # means the text was refused as a whole; editing any text field removes
    # it.
    #
    # Problems with the campaign's own settings, such as a missing recipient
    # list, and with the partner's profile, such as a missing logo, are
    # reported on `Campaign.ActivationIssues`, not here.
    member activation_issues : ::Array(AWS::PartnerCentralMarketing::ActivationIssue), "ActivationIssues", required: true

    # DOCUMENT only: the words a page uses for this document, such as
    # "eBook". Fill an `AssetLink` field's `LabelFieldId` with it when the
    # partner picks this asset.
    member link_label : ::String, "LinkLabel"

    # How the most recent hand-over to the delivery platform ended.
    #
    # The hand-over, not the delivery: if DG got the artifact scheduled at
    # the platform this is SUCCEEDED, and whether the platform then
    # delivered is `DeliveryStatus`. Per category the hand-over point is —
    # email: the mailing armed; social: the create, which *is* the schedule;
    # landing page: create plus publish-personalisation; document: bytes
    # written.
    #
    # Read with `State` this is what separates a stopped asset (INACTIVE
    # with SUCCEEDED here) from one never activated (INACTIVE with this
    # member absent) — a stop does not change how the last *activation*
    # went.
    #
    # There is no public UNKNOWN. A hand-over whose outcome DG cannot yet
    # determine reports IN_PROGRESS, because a partner's action is identical
    # either way and there is nothing to do with "unknown". Reporting it as
    # FAILED would be the harmful collapse: that reads as safe to retry, and
    # a retry on an at-most-once create publishes a second live object.
    #
    # Omitted before the first activation attempt.
    member last_activation_status : (AWS::PartnerCentralMarketing::AttemptStatus | ::String), "LastActivationStatus", converter: AWS::PartnerCentralMarketing::Converters::AttemptStatus

    # What the platform did with the artifact after accepting it.
    #
    # EMAIL and SOCIAL_POST only — absent on every other category, which
    # has no delivery event. See the DeliveryStatus docs.
    member delivery_status : (AWS::PartnerCentralMarketing::DeliveryStatus | ::String), "DeliveryStatus", converter: AWS::PartnerCentralMarketing::Converters::DeliveryStatus

    # Why delivery failed. Present only when DeliveryStatus is FAILED. For
    # an email the platform rejected: SENDER_EMAIL_INVALID,
    # RECIPIENT_LIST_EMPTY, MAILING_CREDITS_EXHAUSTED or
    # RECIPIENT_LIMIT_EXCEEDED. Otherwise DELIVERY_FAILED. A Facebook post
    # refused because its connection has no Page is FAILED with
    # SOCIAL_CONNECTION_PAGE_REQUIRED, and withdrawn: reconnect Facebook
    # with a Page selected. A social post the platform stopped retrying,
    # because it could not publish within 12 hours of its scheduled time, is
    # FAILED with DELIVERY_FAILED. Any other social post that could not be
    # published stays PENDING while it is investigated, and is reported
    # FAILED with DELIVERY_FAILED once it is confirmed it will not go out.
    # Deactivate and activate the asset again to retry.
    member delivery_status_reason : (AWS::PartnerCentralMarketing::CampaignAssetStateReason | ::String), "DeliveryStatusReason", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetStateReason

    # The asset template this asset was created from: the
    # `SourceAssetTemplateIdentifier` its `BatchCreateCampaignAsset` entry
    # named, one of `GetCampaignTemplate`'s
    # `CampaignTemplate.AssetTemplates[].Id`. Set at create and never
    # writable. Absent on an asset created before DG recorded it, which
    # can't be activated either. A campaign holds at most one asset per
    # asset template, so this is how a client matches a campaign's assets to
    # its template's asset templates, for example to create the same assets
    # in another campaign. Names don't identify one: two asset templates can
    # share a name.
    member source_asset_template_id : ::String, "SourceAssetTemplateId"

    # SOCIAL_POST only: the platform the post goes to, set from its template
    # and never writable. The same value
    # `CampaignAssetSummary.SocialPlatform` reports. Absent for every other
    # category.
    member social_platform : (AWS::PartnerCentralMarketing::Platform | ::String), "SocialPlatform", converter: AWS::PartnerCentralMarketing::Converters::Platform

    # Concrete file format of the finished artifact. For `DOWNLOAD_ONLY`
    # this is the format of the object export copies through verbatim.
    member file_format : (AWS::PartnerCentralMarketing::FileFormat | ::String), "FileFormat", converter: AWS::PartnerCentralMarketing::Converters::FileFormat

    # When this asset sends, as chosen with UpdateCampaignAsset. `EMAIL` and
    # `SOCIAL_POST` only — the two categories whose delivery platform
    # holds a schedule of its own. Absent until chosen, and then the asset
    # reports `SEND_MODE_MISSING`.
    member send_mode : (AWS::PartnerCentralMarketing::SendMode | ::String), "SendMode", converter: AWS::PartnerCentralMarketing::Converters::SendMode

    # The send time, present only when `SendMode` is `SCHEDULED`. It reaches
    # the delivery platform at the asset's next activation.
    #
    # Was `scheduleDate: UtcDate`; retyped with the write member of the same
    # name.
    member scheduled_send_at : ::Time, "ScheduledSendAt", converter: AWS::JSON::EpochSecondsConverter

    # The asset's pinned template fields — the field schema copied from
    # the blueprint at instantiation, each paired with the partner's current
    # value. Present on every asset instantiated from a blueprint that
    # offers editable fields, whatever its category (design section 3.1);
    # absent on one whose blueprint offers none.
    member field_values : ::Array(AWS::PartnerCentralMarketing::CampaignAssetFieldValue), "FieldValues"

    # The asset's AWS-authored layout, as stable public CDN URLs composed
    # from the fileKeys copied off the blueprint at instantiation. Together
    # with FieldValues this makes the asset self-describing: a client
    # renders the edit form and shows the real layout while editing, with no
    # template lookup.
    #
    # The stored form is a bare object key and the URL is composed on read.
    # The key is revision-addressed and prior revisions are retained, so the
    # key IS the pin — nothing is copied into the asset bucket, and there
    # is no version parameter to carry (DG-038).
    #
    # One entry for every category except LANDING_PAGE, which has two and
    # distinguishes them with PageType.
    #
    # On a multi-layout asset, the SELECTED option's pages only (its first
    # option when none is stored); each option's own previews are on
    # layout.options.
    member layout_previews : ::Array(AWS::PartnerCentralMarketing::LayoutPreview), "LayoutPreviews"

    # A multi-layout asset's layout choice (DG-044): the selection once
    # made, and every option the asset was created with. Absent for a
    # single-layout asset.
    #
    # FieldValues is always the union of every option's fields, selected or
    # not, so a client can switch layouts without a round trip: each option
    # lists its own FieldIds. The selection drives layout.selected and the
    # top-level LayoutPreviews only.
    member layout : AWS::PartnerCentralMarketing::CampaignAssetLayout, "Layout"

    # The live public address this asset's activation produced.
    #
    # A landing page's page URL, read back from the delivery platform at
    # activation and preserved across every convergence; a document's public
    # CDN URL, composed on read from the key the publish wrote. Absent until
    # the asset activates, and absent for EMAIL and SOCIAL_POST, which
    # produce no partner-addressable URL of their own.
    #
    # For a landing page this is the entire deliverable — without it a
    # partner has no way to learn where their live page is. A WIDGET landing
    # page reports none: it is embedded rather than standalone, so absence
    # there is expected rather than a fault.
    member public_url : ::String, "PublicUrl"

    # Creation timestamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Last update timestamp.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", campaign_id="
      @campaign_id.inspect(io)
      io << ", category="
      @category.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", activation_issues="
      @activation_issues.inspect(io)
      io << ", link_label="
      @link_label.inspect(io)
      io << ", last_activation_status="
      @last_activation_status.inspect(io)
      io << ", delivery_status="
      @delivery_status.inspect(io)
      io << ", delivery_status_reason="
      @delivery_status_reason.inspect(io)
      io << ", source_asset_template_id="
      @source_asset_template_id.inspect(io)
      io << ", social_platform="
      @social_platform.inspect(io)
      io << ", file_format="
      @file_format.inspect(io)
      io << ", send_mode="
      @send_mode.inspect(io)
      io << ", scheduled_send_at="
      @scheduled_send_at.inspect(io)
      io << ", field_values="
      io << "[REDACTED]"
      io << ", layout_previews="
      @layout_previews.inspect(io)
      io << ", layout="
      @layout.inspect(io)
      io << ", public_url="
      @public_url.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # How one asset named in a task is going.
  class CampaignAssetActivationOutcome
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset this outcome belongs to.
    member campaign_asset_id : ::String, "CampaignAssetId", required: true

    # **Required.**
    # This asset's contribution to the task's status.
    member status : (AWS::PartnerCentralMarketing::CampaignAssetActivationStatus | ::String), "Status", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetActivationStatus, required: true

    # Why the activation did not succeed. Present when status is FAILED.
    member reason : (AWS::PartnerCentralMarketing::CampaignAssetStateReason | ::String), "Reason", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetStateReason

    # A description of `Reason` for display. Don't parse it. For a
    # mailing-credit shortfall it states the credits needed and remaining.
    member message : ::String, "Message"

    define_shape_methods
  end

  # How ONE asset's activation is going, inside a task.
  #
  # Pairs with CampaignAssetActivationTaskStatus: that one is the aggregate,
  # this one is a single asset's contribution to it. Partner Central names
  # its task status per flow rather than sharing one, and this follows that.
  #
  # Deliberately NOT `AttemptStatus`, even though the three values coincide
  # today. `AttemptStatus` is the **asset's own attempt** axis
  # (`LastActivationStatus`); this is a **per-asset outcome inside a task
  # resource**. Identical values do not make two things the same axis, and
  # sharing one enum across unrelated axes means a value added for either
  # appears in the SDK of both. A dedicated enum is additive and safe — do
  # not "simplify" this back.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetActivationStatus, CampaignAssetActivationStatus,
    {InProgress, "IN_PROGRESS", "The activation is under way, **or** has been accepted and not started yet,\n**or** its outcome is not yet known. Nothing to act on — poll again.\n\nAll three, deliberately. The value is written when the task is created,\nbefore anything has begun, so a narrower reading would be untrue. An asset\nwaiting on a prerequisite is not distinguished from one mid-hand-over: the\ncaller's action is identical, and with dependency levels and bounded\nconcurrency the distinction would conflate \"blocked by a prerequisite\"\nwith \"waiting for a slot\" with \"the run has not reached it\"."},
    {Succeeded, "SUCCEEDED", "The delivery platform holds the asset."},
    {Failed, "FAILED", "The activation did not succeed. `Reason` says why, and whether retrying\nas-is is enough."},
  )

  # An activation task's status, aggregated over every asset it accepted.
  #
  # Pairs with CampaignAssetActivationStatus: this is the aggregate, that is
  # one asset's contribution to it.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetActivationTaskStatus, CampaignAssetActivationTaskStatus,
    {InProgress, "IN_PROGRESS", "At least one asset has not reached a terminal status."},
    {Succeeded, "SUCCEEDED", "Every asset in the task activated."},
    {PartialFailure, "PARTIAL_FAILURE", "Some assets activated and some did not — read `Assets` to see which.\n\nThis value is what makes the aggregate a summary rather than a verdict: it\nreports the mixed outcome *and* points at the per-asset detail on the same\nresource, instead of collapsing a nine-of-ten launch into a flat failure.\nPartner Central's task statuses have no equivalent, because neither of its\ntasks fans out over independent children; this one does, so the value is a\nconsidered extension rather than a divergence."},
    {Failed, "FAILED", "No asset activated, or the run could not proceed at all."},
  )

  # The kind of a campaign asset.
  #
  # Shares its vocabulary with CampaignAssetTemplateType, deliberately: an
  # asset is instantiated from a blueprint and carries the blueprint's kind
  # forward, so two spellings of one concept only ever diverge.
  # LANDING_PAGE, SOCIAL_POST and BANNER_AD were previously WEBPAGE, SOCIAL
  # and VISUAL_AD here while the template side already used these names, and
  # nothing mapped between them.
  #
  # DG-038 removed VIDEO. Its own comment here recorded why it was the odd
  # one -- "video assets are uploaded rather than instantiated from a
  # blueprint" -- and once BatchCreateCampaignAsset became the only create
  # path, nothing uploads an asset into existence, so the value was
  # unreachable rather than merely unused. The five remaining values
  # correspond one-to-one with CampaignAssetTemplateType, which is what lets
  # the blueprint-to-category mapping be a total switch with no default arm.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetCategory, CampaignAssetCategory,
    {Email, "EMAIL", "An email."},
    {LandingPage, "LANDING_PAGE", "A hosted landing page."},
    {SocialPost, "SOCIAL_POST", "A post on a social platform."},
    {BannerAd, "BANNER_AD", "A display banner ad."},
    {Document, "DOCUMENT", "A downloadable print document."},
  )

  # Machine-readable cause of an export task failure. Dedicated to the
  # export flow; see CampaignAssetExportFailureReason.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetExportFailureCode, CampaignAssetExportFailureCode,
    {ExportTimeout, "EXPORT_TIMEOUT", "The task exceeded its time budget before completing."},
    {ExportTooLarge, "EXPORT_TOO_LARGE", "The resolvable content exceeded the maximum export size."},
    {PackagingError, "PACKAGING_ERROR", "The archive could not be assembled or uploaded."},
    {SourceObjectMissing, "SOURCE_OBJECT_MISSING", "A source object referenced by an asset could not be read."},
    {InternalError, "INTERNAL_ERROR", "The task could not record its outcome because of an internal error. Start\na new export."},
  )

  # Why a campaign asset export task failed. Present only when the task's
  # status is FAILED.
  #
  # Dedicated to the export flow — deliberately not the service-wide
  # FailureReason/FailureCode, so export codes are not advertised in the
  # SDKs of unrelated operations. Treat an unrecognised code as an
  # unspecified failure and fall back to message.
  class CampaignAssetExportFailureReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Machine-readable failure cause.
    member code : (AWS::PartnerCentralMarketing::CampaignAssetExportFailureCode | ::String), "Code", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetExportFailureCode, required: true

    # **Required.**
    # Human-readable explanation.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # The state of a campaign asset export task.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetExportTaskStatus, CampaignAssetExportTaskStatus,
    {InProgress, "IN_PROGRESS", "The task is running: assets are being resolved and packaged. No download\nis available yet."},
    {Completed, "COMPLETED", "The task finished successfully. The archive is available via a presigned\ndownload from GetCampaignAssetExportTask."},
    {Failed, "FAILED", "The task did not finish successfully. See FailureReason."},
  )

  # One template field on an asset: the schema snapshot taken at
  # instantiation plus the current value. The value is absent while the
  # field is unfilled.
  #
  # Schema and value are one shape rather than two lists because a client
  # rendering an edit form needs both together, and because the pin (design
  # section 3.1) is what an update validates against — separating them
  # would let values outlive the schema they were checked against.
  #
  # Addressed by the **DG** FieldId throughout. The delivery platform's own
  # field-definition ids stay on the template record and are joined in at
  # activation, so a vendor identifier never reaches an asset row or a
  # response (DG-025 containment).
  class CampaignAssetFieldValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The field schema (snapshot from the template).
    member field : AWS::PartnerCentralMarketing::CampaignAssetTemplateField, "Field", required: true

    # The field's current value; the variant matches the field's type.
    member value : AWS::PartnerCentralMarketing::TemplateFieldValue::Type, "Value", converter: AWS::PartnerCentralMarketing::TemplateFieldValue

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " field="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An image stored on one of your assets, named by the field that holds it.
  class CampaignAssetImageSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The source campaign's id or ARN.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The source asset's id.
    member campaign_asset_identifier : ::String, "CampaignAssetIdentifier", required: true

    # **Required.**
    # The source image field.
    member field_id : ::String, "FieldId", required: true

    define_shape_methods
  end

  # A multi-layout asset's layout choice: the selection, when made, and its
  # options.
  class CampaignAssetLayout
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Every option the asset was created with, in authored order.
    member options : ::Array(AWS::PartnerCentralMarketing::CampaignAssetLayoutOption), "Options", required: true

    # The selected option's value. An asset is created with its first option
    # selected; an asset created before that rule, with none stored, reports
    # and activates its first option.
    member selected : ::String, "Selected"

    define_shape_methods
  end

  # One layout a multi-layout asset offers.
  class CampaignAssetLayoutOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The value that selects this option.
    member value : ::String, "Value", required: true

    # **Required.**
    # The fields this option uses: the FieldValues that stay in scope when
    # it is selected. Lets a client show an option's form before selecting
    # it.
    member field_ids : ::Array(::String), "FieldIds", required: true

    # Display label.
    member label : ::String, "Label"

    # This option's pages, in page order.
    member layout_previews : ::Array(AWS::PartnerCentralMarketing::LayoutPreview), "LayoutPreviews"

    define_shape_methods
  end

  # The lifecycle position of a campaign asset.
  #
  # Answers exactly one question — is the asset live — and reports
  # current truth only. The evaluations *about* the asset are separate
  # members: `LastActivationStatus` for how the last hand-over to the
  # delivery platform ended, and `DeliveryStatus` for the send. No member's
  # value depends on another's, so there is nothing to rank.
  #
  # `State` rather than `Status`, and narrowing this enum is what *earns*
  # the name rather than putting it at risk. The AWS Common Terms test for
  # `State` is whether a resource exposes "two or more resource attributes,
  # one of which may refer to status" — and `CampaignAsset` now exposes
  # exactly that shape: `State` beside `LastActivationStatus` and
  # `DeliveryStatus`. So this is no longer a lone enum dressed up as a
  # condition; it is the lifecycle position sitting next to the named status
  # attributes, flat rather than nested. Read on its own the member looks
  # like a single attribute and the standard would ask for `Status`; read on
  # the resource it is the aggregate the standard reserves `State` for.
  # Same-domain precedent: Amazon Connect Campaigns uses `State` for a
  # campaign's lifecycle and `Status` for a job. Recorded for API office
  # hours.
  #
  # Distinguish a stopped asset from one never started by whether StartedAt
  # is set; StartedAt is never cleared, not even by a stop.
  #
  # This enum carried five values, `IN_PROGRESS` and `FAILED` alongside the
  # two below plus `COMPLETED`, and all three were removed rather than
  # deprecated.
  #
  # `IN_PROGRESS` and `FAILED` went because **a single projected value could
  # not answer "is it live?"** — a live asset with a scan in flight and a
  # *stopped* asset with a scan in flight both projected `IN_PROGRESS`, and
  # `FAILED` collapsed the same way, because the projection ranked its
  # inputs by a frozen precedence and precedence discards facts. The fact it
  # discarded was liveness. The three internal axes the projection read now
  # map onto this member plus `LastActivationStatus` plus one internal-only
  # distinction, with no information lost. See campaign-asset-design.md §2
  # and §6.
  #
  # `COMPLETED` went because it was doing delivery's job: it meant
  # "delivered", which is a delivery outcome and not a lifecycle position.
  # For an email it was exactly `DeliveryStatus = DELIVERED`, already
  # modelled and already on the asset; for a social post it was
  # **unachievable**, because this service cannot observe social delivery at
  # all — so half of its stated meaning, "the email was sent, or the post
  # published", was never reachable. The other three startable types have no
  # delivery event whatever. It had no writer and no reader.
  #
  # Anyone reintroducing a terminal position needs a fact observable for
  # **every** startable type, which `DeliveryStatus` explicitly is not —
  # it covers only EMAIL and SOCIAL_POST.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetState, CampaignAssetState,
    {Inactive, "INACTIVE", "Not live. Either never started, or started and since stopped — StartedAt\ntells them apart. Also the position throughout an *initial* publication,\nbecause nothing is live until the delivery platform holds the object."},
    {Active, "ACTIVE", "Live: **the delivery platform holds the asset**, whether or not delivery\nhas since happened. A landing page is serving; a send or post is armed, or\nhas already gone out. Stays ACTIVE throughout a *re*-publication, because\nthe previously published content is still live while the new content is\nhanded over — and stays ACTIVE after delivery, because activation means\nthe platform is armed or serving and never meant anything had been\ndelivered. Delivery is reported separately by `DeliveryStatus`."},
  )

  # Why an asset could not be, or was not, activated or delivered — the
  # one per-asset reason vocabulary: a task outcome's `Reason` (refused up
  # front or failed during the run), an `ActivationIssue`'s `Code`,
  # DeactivateCampaignAsset's `StateReason`, and an asset's
  # `DeliveryStatusReason`.
  #
  # Some of these require a change before another attempt can succeed;
  # others are transient and a retry is enough. Treat an unrecognised value
  # as transient and retryable.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetStateReason, CampaignAssetStateReason,
    {AssetNotFound, "ASSET_NOT_FOUND", "No such asset in this campaign."},
    {AssetNotStartable, "ASSET_NOT_STARTABLE", "This kind of asset produces nothing at activation — it is downloaded\nrather than published. Not retryable and not fixable: it is a property of\nthe asset's type."},
    {AssetStartInProgress, "ASSET_START_IN_PROGRESS", "An activation for this asset is already under way, or its outcome is not\nyet known. Retry once the outcome is visible."},
    {AssetAlreadyActive, "ASSET_ALREADY_ACTIVE", "This email or social post is live, so it is neither edited nor\nre-activated in place. Deactivate it first; the next activation sends\neverything current."},
    {SendWindowTooSoon, "SEND_WINDOW_TOO_SOON", "The stored send time is less than an hour away, too soon to arm. Set one\nat least an hour out with UpdateCampaignAsset."},
    {RequiredFieldMissing, "REQUIRED_FIELD_MISSING", "A field the template marks `Required` has no value of the partner's own.\nFix first: fill it with UpdateCampaignAsset. The asset's\n`ActivationIssues` names each field."},
    {RecipientListMissing, "RECIPIENT_LIST_MISSING", "The campaign has no recipient list, and this is an email. Set\n`EmailTarget` with UpdateCampaign. Reported on GetCampaign's\n`ActivationIssues`."},
    {EngagementGroupsUnavailable, "ENGAGEMENT_GROUPS_UNAVAILABLE", "The campaign has engagement groups, and this is an email, but this stage\ncan't resolve engagement groups to recipients yet.\nStartCampaignAssetActivationTask refuses rather than send to `EmailTarget`\nalone. Reported on GetCampaign's `ActivationIssues`. It clears when the\nstage can resolve groups, with no change to the campaign."},
    {SenderEmailMissing, "SENDER_EMAIL_MISSING", "The campaign has no sender address, and this is an email. Set\n`SenderEmail` with UpdateCampaign, on the domain of the partner's alliance\nlead email. Reported on GetCampaign's `ActivationIssues`."},
    {EndOnMissing, "END_ON_MISSING", "The campaign has no `EndOn`, the last day of its run window. Every asset\nneeds it. Set `EndOn` with UpdateCampaign. Reported on GetCampaign's\n`ActivationIssues`."},
    {AssetContentMissing, "ASSET_CONTENT_MISSING", "The asset's content has nothing for the delivery platform to publish —\nno field the partner filled. Fill its fields."},
    {AssetNotActivatable, "ASSET_NOT_ACTIVATABLE", "The asset cannot be built from what it pinned at creation. Recreate it\nfrom its template."},
    {TemplateChanged, "TEMPLATE_CHANGED", "The template the asset came from changed underneath it, so its pinned\nlayout no longer matches the delivery platform's. Recreate the asset."},
    {PartnerImageRejected, "PARTNER_IMAGE_REJECTED", "Content moderation refused an image the partner uploaded, or the image is\nin a format moderation cannot read. The asset's `ActivationIssues` name\nthe field; upload a different image. Start refuses the asset until the\nfield is edited. For the campaign's badge, GetCampaign's\n`ActivationIssues` name `CampaignSetting` `PARTNER_BADGE` and the assets\nthat show it: set a different `PartnerBadge` with UpdateCampaign."},
    {PrerequisiteAssetNotActive, "PREREQUISITE_ASSET_NOT_ACTIVE", "This asset embeds output from another asset in the campaign that is not\nlive yet. Start that asset first. See prerequisiteAssetIds."},
    {PartnerNotProvisioned, "PARTNER_NOT_PROVISIONED", "The partner is not set up for campaign delivery yet."},
    {RecipientListEmpty, "RECIPIENT_LIST_EMPTY", "The campaign's audience resolved to no recipients."},
    {RecipientLimitExceeded, "RECIPIENT_LIMIT_EXCEEDED", "The campaign's audience exceeds the per-send recipient limit."},
    {ContactOptInRequired, "CONTACT_OPT_IN_REQUIRED", "Recipients must opt in before they can be sent to."},
    {MailingCreditsExhausted, "MAILING_CREDITS_EXHAUSTED", "No sending capacity remains."},
    {SenderEmailInvalid, "SENDER_EMAIL_INVALID", "The sender email address was rejected. Use a different sender."},
    {SocialConnectionMissing, "SOCIAL_CONNECTION_MISSING", "The post has no connected account on its platform: none is connected, or\nthe one the campaign chose (`Campaign$SocialConnections`) no longer is.\nConnect one, or choose another."},
    {SocialConnectionExpired, "SOCIAL_CONNECTION_EXPIRED", "The connected social account is no longer authorized. Reconnect it."},
    {SocialConnectionPageRequired, "SOCIAL_CONNECTION_PAGE_REQUIRED", "The Facebook connection has no Page selected, and Facebook posts go to a\nPage. Reconnect Facebook and select a Page."},
    {DeliveryFailed, "DELIVERY_FAILED", "The asset was accepted for delivery but was not delivered. Retry."},
    {InternalError, "INTERNAL_ERROR", "The activation failed inside the service or the delivery platform. Nothing\nin the asset needs to change. Try again later.\n\nCovers every delivery-platform outcome that is not a refusal the partner\ncan act on: an error, no answer, or a social post accepted without an id.\n\"Try again later\", not \"retry\": for a social post, a create that did land\nleaves no handle, so trying again can publish it a second time."},
    {MailingCreditsInsufficient, "MAILING_CREDITS_INSUFFICIENT", "The partner's mailing credits are fewer than this activation needs: one\nper recipient for every email asset in the task. Every email in the task\nis refused together; other assets are unaffected. Add credits or activate\nfewer emails, then retry. Passing this check does not guarantee the send\n— credits are debited when the mailing sends, and other campaigns draw\non the same balance."},
    {PartnerProfileFieldMissing, "PARTNER_PROFILE_FIELD_MISSING", "The partner's AWS Partner Central profile lacks a value every asset needs\n— the display name, the website, or a logo Partner Central Marketing can\nuse (a PNG or JPEG image). Named by the issue's `PartnerProfileField`; set\nit in Partner Central. Reported on GetCampaign's `ActivationIssues`,\nagainst every asset: StartCampaignAssetActivationTask refuses the whole\nrequest until it is set."},
    {PartnerProfileFieldDoesNotFit, "PARTNER_PROFILE_FIELD_DOES_NOT_FIT", "A value from your Partner Central profile, or one derived from it, does\nnot fit a document of this campaign: it is too long for the document's\nbox, or uses characters the document cannot show in the campaign's\nlanguage. Shorten it in Partner Central, or, when the issue's\n`PartnerProfileField` is `PARTNER_DETAILS` or `COPYRIGHT_AND_DETAILS`,\nshorten the campaign's `PartnerAddress` with UpdateCampaign. Named by the\nissue's `PartnerProfileField` on GetCampaign's `ActivationIssues`, which\nlists only the document assets it does not fit;\nStartCampaignAssetActivationTask refuses those assets and starts the\nothers."},
    {SocialConnectionNotChosen, "SOCIAL_CONNECTION_NOT_CHOSEN", "You hold two or more connections on the post's platform and the campaign\nchose none. Choose one with UpdateCampaign's `SocialConnections`. Reported\nby the activation, not by GetCampaign: the choice is checked against your\nconnections only when the post is created."},
    {PrivacyPolicyUrlMissing, "PRIVACY_POLICY_URL_MISSING", "The campaign has no privacy policy URL, and this asset's footer links it.\nSet `PrivacyPolicyUrl` with UpdateCampaign. Reported on GetCampaign's\n`ActivationIssues`."},
    {PartnerAddressMissing, "PARTNER_ADDRESS_MISSING", "The campaign has no postal address, and this is an email that shows it\n(commercial email must carry the sender's address). Set `PartnerAddress`\nwith UpdateCampaign. Reported on GetCampaign's `ActivationIssues`."},
    {SendModeMissing, "SEND_MODE_MISSING", "This email or social post has no send mode: choose `SendMode` with\nUpdateCampaignAsset, `ON_ACTIVATION` or `SCHEDULED` with a time. Reported\non the asset's `ActivationIssues`, with no `FieldId`."},
    {ContentRejected, "CONTENT_REJECTED", "Content moderation refused the asset's text as unsafe to publish. The\nasset's `ActivationIssues` name the field to edit, or no field when the\ntext was refused as a whole; Start refuses the asset until it is edited."},
    {UrlNotAllowed, "URL_NOT_ALLOWED", "The asset carries a URL, and your AWS Partner Central primary path has not\nreached the Confirmed stage. Remove the URL to publish this asset, or\nadvance your primary path. The asset's `ActivationIssues` name the field;\na link Partner Central Marketing writes to another asset in the campaign\nis unaffected."},
    {SenderNotApproved, "SENDER_NOT_APPROVED", "The delivery platform refused to verify the campaign's sender address for\nyour account, so the email was not scheduled: from 2026-11-15 the platform\nsends only from a verified address. Set a different `SenderEmail` with\nUpdateCampaign, an address on the domain of your alliance lead's email in\nAWS Partner Central, then activate the email again."},
  )

  # Summary representation of an asset for list operations.
  class CampaignAssetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The asset category.
    member category : (AWS::PartnerCentralMarketing::CampaignAssetCategory | ::String), "Category", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetCategory, required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # DOCUMENT only: the words a page uses for this document, such as
    # "eBook". A client listing the candidates for an `AssetLink` field
    # reads it here, so a preview can update on pick without a fetch.
    member link_label : ::String, "LinkLabel"

    # Where the asset sits in its lifecycle.
    member state : (AWS::PartnerCentralMarketing::CampaignAssetState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetState

    # How the last hand-over to the delivery platform ended. Absent before
    # the first activation.
    member last_activation_status : (AWS::PartnerCentralMarketing::AttemptStatus | ::String), "LastActivationStatus", converter: AWS::PartnerCentralMarketing::Converters::AttemptStatus

    # Whether the platform has delivered the asset.
    member delivery_status : (AWS::PartnerCentralMarketing::DeliveryStatus | ::String), "DeliveryStatus", converter: AWS::PartnerCentralMarketing::Converters::DeliveryStatus

    # Why delivery failed. Present only when DeliveryStatus is FAILED. For
    # an email the platform rejected: SENDER_EMAIL_INVALID,
    # RECIPIENT_LIST_EMPTY, MAILING_CREDITS_EXHAUSTED or
    # RECIPIENT_LIMIT_EXCEEDED. Otherwise DELIVERY_FAILED. A Facebook post
    # refused because its connection has no Page is FAILED with
    # SOCIAL_CONNECTION_PAGE_REQUIRED, and withdrawn: reconnect Facebook
    # with a Page selected. A social post the platform stopped retrying,
    # because it could not publish within 12 hours of its scheduled time, is
    # FAILED with DELIVERY_FAILED. Any other social post that could not be
    # published stays PENDING while it is investigated, and is reported
    # FAILED with DELIVERY_FAILED once it is confirmed it will not go out.
    # Deactivate and activate the asset again to retry.
    member delivery_status_reason : (AWS::PartnerCentralMarketing::CampaignAssetStateReason | ::String), "DeliveryStatusReason", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetStateReason

    # The asset template this asset was created from. The same value
    # `CampaignAsset.SourceAssetTemplateId` reports, and absent when it is.
    member source_asset_template_id : ::String, "SourceAssetTemplateId"

    # SOCIAL_POST only: the platform the post goes to. Join it with
    # ListSocialConnections' status for that platform to show a post that
    # cannot activate (a connection missing, EXPIRED or PAGE_REQUIRED)
    # before Start is pressed.
    member social_platform : (AWS::PartnerCentralMarketing::Platform | ::String), "SocialPlatform", converter: AWS::PartnerCentralMarketing::Converters::Platform

    # When the asset first went live, set once. Absent if it never has.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # Concrete file format of the finished artifact.
    member file_format : (AWS::PartnerCentralMarketing::FileFormat | ::String), "FileFormat", converter: AWS::PartnerCentralMarketing::Converters::FileFormat

    # When this asset sends, as chosen with UpdateCampaignAsset. `EMAIL` and
    # `SOCIAL_POST` only — the two categories whose delivery platform
    # holds a schedule of its own. Absent until chosen, and then the asset
    # reports `SEND_MODE_MISSING`.
    member send_mode : (AWS::PartnerCentralMarketing::SendMode | ::String), "SendMode", converter: AWS::PartnerCentralMarketing::Converters::SendMode

    # The send time, present only when `SendMode` is `SCHEDULED`. It reaches
    # the delivery platform at the asset's next activation.
    #
    # Was `scheduleDate: UtcDate`; retyped with the write member of the same
    # name.
    member scheduled_send_at : ::Time, "ScheduledSendAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # One asset blueprint inside a campaign template. The id is template-local
  # — an asset template is not a standalone resource and has no ARN.
  class CampaignAssetTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The template-local asset template identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The kind of asset this blueprint instantiates as.
    member type_ : (AWS::PartnerCentralMarketing::CampaignAssetTemplateType | ::String), "Type", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetTemplateType, required: true

    # **Required.**
    # Display label; becomes the instantiated asset's name.
    member label : ::String, "Label", required: true

    # Ordering for preview and instantiation.
    member display_order : ::Int32, "DisplayOrder"

    # The editable-field schema, copied and pinned onto each campaign asset
    # at create. Fields the service fills itself are not listed.
    member fields : ::Array(AWS::PartnerCentralMarketing::CampaignAssetTemplateField), "Fields"

    # Previews of the AWS-authored layout skeleton.
    member layout_previews : ::Array(AWS::PartnerCentralMarketing::LayoutPreview), "LayoutPreviews"

    # The asset templates this one embeds output from, such as an email's
    # landing page. Each must be in the same `BatchCreateCampaignAsset`
    # request or already an asset on the campaign, else the create is
    # refused `PREREQUISITE_ASSET_MISSING`; include them when the partner
    # picks this one. Absent when there are none. A link the partner
    # chooses, such as a landing page's download button, is not listed here:
    # it is an `AssetLink` field and needs nothing at create.
    member prerequisite_asset_template_ids : ::Array(::String), "PrerequisiteAssetTemplateIds"

    # SOCIAL_POST only: the platform an asset made from this blueprint posts
    # to, which the asset reports as `SocialPlatform`. Fixed by the
    # template, so a client can show which social connection the post needs
    # before it is created. Absent for every other type.
    member social_platform : (AWS::PartnerCentralMarketing::Platform | ::String), "SocialPlatform", converter: AWS::PartnerCentralMarketing::Converters::Platform

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", label="
      @label.inspect(io)
      io << ", display_order="
      @display_order.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", layout_previews="
      @layout_previews.inspect(io)
      io << ", prerequisite_asset_template_ids="
      @prerequisite_asset_template_ids.inspect(io)
      io << ", social_platform="
      @social_platform.inspect(io)
      io << ">"
    end
  end

  # One slot in an asset template's layout: addressing key, placement, and
  # the field kind carrying its own constraints, placeholder or default.
  class CampaignAssetTemplateField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The field identifier; matches a {{fieldId}} slot in the layout.
    member field_id : ::String, "FieldId", required: true

    # **Required.**
    # The field kind, with that kind's constraints, placeholder or default.
    member type_ : AWS::PartnerCentralMarketing::FieldType::Type, "Type", converter: AWS::PartnerCentralMarketing::FieldType, required: true

    # Human-readable name for the field, for display. Authored in the
    # template policy, never derived from the field id or the source
    # layout's field name: the id is a slug (`Page_2_Title`) and is not
    # meant to be shown to a partner. Absent on fields imported before
    # labels existed.
    member label : ::String, "Label"

    # What belongs in this field, in English: its role in the asset and what
    # good content for it is (for example "Headline that names the customer
    # and leads with a source-backed statistic"). AWS-authored with the
    # template; never written by a partner. Absent when the template carries
    # none, never empty. Pinned onto the asset with the field, so a
    # corrected description reaches assets created after the correction.
    member description : ::String, "Description"

    # Layout section the field belongs to.
    member section : (AWS::PartnerCentralMarketing::TemplateFieldSection | ::String), "Section", converter: AWS::PartnerCentralMarketing::Converters::TemplateFieldSection

    # One-based page number, for paginated layouts (print documents).
    member page : ::Int32, "Page"

    # Whether the field must be filled before the asset can be activated.
    # Derived from DG policy — never inherited from an upstream authoring
    # system.
    #
    # Required for activation, not for saving: `UpdateCampaignAsset` accepts
    # partial content and may clear a required field. An unfilled required
    # field appears in the asset's `ActivationIssues` as
    # `REQUIRED_FIELD_MISSING`, and activation refuses the asset with the
    # same code.
    #
    # A text field is filled only by a non-blank value, and a rich-text
    # field only by a value with non-blank text; a `Placeholder` never fills
    # one. An image field is filled by the partner's image or by the
    # template's `DefaultValue`. A field the campaign fills
    # (`CampaignSetting`) or the partner's profile fills
    # (`PartnerProfileField`) is never unfilled on the asset.
    member required : ::Bool, "Required"

    # The campaign setting this field shows, when it shows one: the partner
    # sets it once on the campaign and every asset displays it. Present only
    # on such fields.
    #
    # A client shows the field as "Set on the campaign", linking to the
    # campaign, rather than as an input. `UpdateCampaignAsset` refuses a
    # value for it with `FIELD_SET_ON_CAMPAIGN`, and on an asset the field
    # carries no value: read it from the named member of `GetCampaign`'s
    # `Campaign`.
    member campaign_setting : (AWS::PartnerCentralMarketing::CampaignSetting | ::String), "CampaignSetting", converter: AWS::PartnerCentralMarketing::Converters::CampaignSetting

    # The partner-profile value this field shows, when it shows one: the
    # partner's AWS Partner Central profile supplies it, and every asset of
    # every campaign displays it. Present only on such fields.
    #
    # A client shows the field as "From your Partner Central profile" rather
    # than as an input. `UpdateCampaignAsset` refuses a value for it with
    # `FIELD_FROM_PARTNER_PROFILE`. On a read the field carries the
    # partner's resolved value — the logo as its URL, the name and website
    # as text — so a slot renders from this list alone; `GetCampaign`'s
    # `Campaign$PartnerProfile` carries the same three values.
    member partner_profile_field : (AWS::PartnerCentralMarketing::PartnerProfileField | ::String), "PartnerProfileField", converter: AWS::PartnerCentralMarketing::Converters::PartnerProfileField

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " field_id="
      @field_id.inspect(io)
      io << ", type_="
      io << "[REDACTED]"
      io << ", label="
      @label.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", section="
      @section.inspect(io)
      io << ", page="
      @page.inspect(io)
      io << ", required="
      @required.inspect(io)
      io << ", campaign_setting="
      @campaign_setting.inspect(io)
      io << ", partner_profile_field="
      @partner_profile_field.inspect(io)
      io << ">"
    end
  end

  # The kind of asset an asset template instantiates as.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignAssetTemplateType, CampaignAssetTemplateType,
    {Email, "EMAIL", "An email."},
    {SocialPost, "SOCIAL_POST", "A post on a social platform."},
    {LandingPage, "LANDING_PAGE", "A hosted landing page."},
    {BannerAd, "BANNER_AD", "A display banner ad."},
    {Document, "DOCUMENT", "A downloadable print document."},
  )

  # A campaign setting, named by its `Campaign` member: one an asset field
  # shows, or one an asset needs before it can activate
  # (`ActivationIssue$CampaignSetting`).
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignSetting, CampaignSetting,
    {SenderEmail, "SENDER_EMAIL", "`Campaign$SenderEmail`."},
    {EndOn, "END_ON", "`Campaign$EndOn`, the last day of the run window. Every asset needs it."},
    {EmailTarget, "EMAIL_TARGET", "`Campaign$EmailTarget`, the recipient list. No field shows it; every email\nasset needs it."},
    {PrivacyPolicyUrl, "PRIVACY_POLICY_URL", "`Campaign$PrivacyPolicyUrl`."},
    {PartnerAddress, "PARTNER_ADDRESS", "`Campaign$PartnerAddress`."},
    {PartnerBadge, "PARTNER_BADGE", "`Campaign$PartnerBadge`. A field showing it falls back to the Standalone\nAWS Partner badge, its `DefaultValue`, while it is unset, so it is never\nmissing; content moderation can reject it."},
  )

  # How to order `ListCampaigns`. Ties break by campaign id, ascending.
  class CampaignSort
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attribute to sort by.
    member sort_by : (AWS::PartnerCentralMarketing::CampaignSortName | ::String), "SortBy", converter: AWS::PartnerCentralMarketing::Converters::CampaignSortName, required: true

    # **Required.**
    # The direction.
    member sort_order : (AWS::PartnerCentralMarketing::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralMarketing::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The attribute `ListCampaigns` sorts by.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignSortName, CampaignSortName,
    {Name, "NAME", "Case-insensitive."},
    {State, "STATE", "In lifecycle order: `DRAFT`, `ACTIVE`, `COMPLETED`."},
    {StartOn, "START_ON", "The campaign's `StartOn`. A campaign with none sorts last in either\ndirection."},
    {CreatedAt, "CREATED_AT", "When the campaign was created."},
  )

  # A campaign's state, derived on every read from its `EndOn` and its
  # assets:
  #
  # 1. `COMPLETED` once the UTC date is after `EndOn` (so a campaign ending
  # today completes at the next UTC midnight). A campaign with no `EndOn`
  # never completes, and cannot activate until it has one; 2. otherwise
  # `ACTIVE` when any of its assets is `ACTIVE`; 3. otherwise `DRAFT`,
  # including a campaign with no assets.
  #
  # A summary of the assets, not a lifecycle: nothing transitions it, it is
  # never stored, and it gates no operation by itself: the refusal on a
  # completed campaign (`CAMPAIGN_COMPLETED`) reads the same `EndOn`.
  # Otherwise whether an asset can be edited, activated or deleted depends
  # on that asset. So a scheduled email counts as `ACTIVE` once armed,
  # before it sends; a campaign stays `DRAFT` during its first activation;
  # deactivating its only active email or social post returns it to `DRAFT`;
  # and a `COMPLETED` campaign can still have live landing pages.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignState, CampaignState,
    {Draft, "DRAFT", "No asset is live and the campaign is not completed."},
    {Active, "ACTIVE", "At least one asset is live and the campaign is not completed."},
    {Completed, "COMPLETED", "The UTC date is after `EndOn`, whatever its assets' states."},
  )

  # Summary representation of a campaign for list operations.
  class CampaignSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign identifier.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # The campaign ARN. Present on the summary so a caller can tag a
    # campaign straight from a list result without a GetCampaign per row —
    # the same reason the audit timestamps are here.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The campaign's state, derived on every read from `EndOn` and its
    # assets. See `CampaignState`.
    member state : (AWS::PartnerCentralMarketing::CampaignState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignState, required: true

    # The language the campaign's assets are written and typeset in. See
    # `Campaign$Language`.
    member language : (AWS::PartnerCentralMarketing::AssetLanguage | ::String), "Language", converter: AWS::PartnerCentralMarketing::Converters::AssetLanguage

    # The first day of the campaign's run window.
    member start_on : ::String, "StartOn"

    # The last day of the campaign's run window.
    member end_on : ::String, "EndOn"

    # Creation timestamp. Present on the summary so a caller can order a
    # list by recency without reading each campaign in full.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Last update timestamp. Present on the summary for the same reason as
    # CreatedAt.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A platform-managed campaign template — an AWS-authored kit of asset
  # blueprints a partner creates a campaign from.
  class CampaignTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign template identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The browsing context the template is listed in. Every template has
    # exactly one.
    member collection : (AWS::PartnerCentralMarketing::CampaignTemplateCollection | ::String), "Collection", converter: AWS::PartnerCentralMarketing::Converters::CampaignTemplateCollection, required: true

    # Target industry for filtering or categorization.
    member industry : (AWS::PartnerCentralMarketing::Industry | ::String), "Industry", converter: AWS::PartnerCentralMarketing::Converters::Industry

    # Campaign use case for filtering or categorization.
    member use_case : ::String, "UseCase"

    # A short overview of the campaign, as plain text in the template's
    # language: no HTML and no character entities. Absent when the template
    # has none; never an empty string.
    member description : ::String, "Description"

    # Language the template is authored in, which a campaign created from it
    # takes. A template has one language; the same content in another
    # language is another template.
    member language_code : (AWS::PartnerCentralMarketing::AssetLanguage | ::String), "LanguageCode", converter: AWS::PartnerCentralMarketing::Converters::AssetLanguage

    # AWS services the template promotes.
    member aws_services : ::Array(::String), "AwsServices"

    # The customer segments the template is written for. Absent when the
    # template names none, in which case it matches every `CustomerSegments`
    # search filter.
    member customer_segments : ::Array((AWS::PartnerCentralMarketing::CustomerSegment | ::String)), "CustomerSegments", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CustomerSegment)

    # The template's marketing themes. Absent when the template names none,
    # in which case it matches every `Themes` search filter.
    member themes : ::Array((AWS::PartnerCentralMarketing::Theme | ::String)), "Themes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::Theme)

    # Estimated setup time.
    member setup_duration : ::String, "SetupDuration"

    # Thumbnail URL.
    member thumbnail_url : ::String, "ThumbnailUrl"

    # The instant the template becomes available to partners. Until then the
    # template does not exist to a partner: SearchCampaignTemplates omits it
    # and GetCampaignTemplate returns ResourceNotFoundException.
    member effective_date_begin : ::Time, "EffectiveDateBegin", converter: AWS::JSON::EpochSecondsConverter

    # The ordered asset blueprints. One call serves both template browsing
    # and server-side copy-at-create.
    member asset_templates : ::Array(AWS::PartnerCentralMarketing::CampaignAssetTemplate), "AssetTemplates"

    # The template's reference materials: guides, briefs, copy blocks and
    # other files a partner downloads and uses in their own channels. Kept
    # apart from `AssetTemplates` because none of them can become a campaign
    # asset — they have no editable field and nothing to activate — and
    # listing them beside the blueprints invited a
    # `BatchCreateCampaignAsset` that could only fail.
    #
    # Absent when the template has none.
    member reference_materials : ::Array(AWS::PartnerCentralMarketing::ReferenceMaterial), "ReferenceMaterials"

    # Creation timestamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Last update timestamp.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", collection="
      @collection.inspect(io)
      io << ", industry="
      @industry.inspect(io)
      io << ", use_case="
      @use_case.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", customer_segments="
      @customer_segments.inspect(io)
      io << ", themes="
      @themes.inspect(io)
      io << ", setup_duration="
      @setup_duration.inspect(io)
      io << ", thumbnail_url="
      @thumbnail_url.inspect(io)
      io << ", effective_date_begin="
      @effective_date_begin.inspect(io)
      io << ", asset_templates="
      io << "[REDACTED]"
      io << ", reference_materials="
      @reference_materials.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Which browsing context a campaign template belongs to. A classification
  # of the template, not a resource: it decides where a client lists the
  # template and grants nothing. Every partner may read and use a template
  # in any collection. Clients must tolerate values added later.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CampaignTemplateCollection, CampaignTemplateCollection,
    {General, "GENERAL", "The general template gallery."},
    {BuildWithAi, "BUILD_WITH_AI", "Build with AI: listed only behind the console's Build with AI entry."},
  )

  # Summary representation of a campaign template, returned by search.
  class CampaignTemplateSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign template identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The browsing context the template is listed in. See
    # `CampaignTemplate$Collection`.
    member collection : (AWS::PartnerCentralMarketing::CampaignTemplateCollection | ::String), "Collection", converter: AWS::PartnerCentralMarketing::Converters::CampaignTemplateCollection, required: true

    # Target industry for filtering or categorization.
    member industry : (AWS::PartnerCentralMarketing::Industry | ::String), "Industry", converter: AWS::PartnerCentralMarketing::Converters::Industry

    # Campaign use case for filtering or categorization.
    member use_case : ::String, "UseCase"

    # The campaign overview. See `CampaignTemplate$Description`.
    member description : ::String, "Description"

    # Language the template is authored in. See
    # `CampaignTemplate$LanguageCode`.
    member language_code : (AWS::PartnerCentralMarketing::AssetLanguage | ::String), "LanguageCode", converter: AWS::PartnerCentralMarketing::Converters::AssetLanguage

    # AWS services the template promotes.
    member aws_services : ::Array(::String), "AwsServices"

    # The customer segments the template is written for. See
    # `CampaignTemplate$CustomerSegments`.
    member customer_segments : ::Array((AWS::PartnerCentralMarketing::CustomerSegment | ::String)), "CustomerSegments", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CustomerSegment)

    # The template's marketing themes. See `CampaignTemplate$Themes`.
    member themes : ::Array((AWS::PartnerCentralMarketing::Theme | ::String)), "Themes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::Theme)

    # Thumbnail URL.
    member thumbnail_url : ::String, "ThumbnailUrl"

    define_shape_methods
  end

  # Catalog shape.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::Catalog, Catalog,
    {Aws, "AWS", "AWS production catalog."},
    {Sandbox, "Sandbox", "Sandbox testing catalog, spelled as IAM's `partnercentral:Catalog` key,\nevery ARN and the Partner Central Selling and Account APIs spell it\n(F-36)."},
  )

  # CompanySize shape.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CompanySize, CompanySize,
    {Startup, "STARTUP", "STARTUP value."},
    {SmallBusiness, "SMALL_BUSINESS", "SMALL_BUSINESS value."},
    {MidMarket, "MID_MARKET", "MID_MARKET value."},
    {Enterprise, "ENTERPRISE", "ENTERPRISE value."},
    {GlobalEnterprise, "GLOBAL_ENTERPRISE", "GLOBAL_ENTERPRISE value."},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # The affected resource identifier. For a uniqueness conflict this is
    # the identifier of the *existing* resource, so the caller can act on it
    # without a separate lookup.
    member resource_id : ::String, "ResourceId"

    # The affected resource type.
    member resource_type : ::String, "ResourceType"

    # Machine-readable cause, for clients that branch on it.
    #
    # An open set of `SCREAMING_SNAKE_CASE` tokens, deliberately typed as a
    # string rather than an enum. `ConflictException` is shared by every
    # resource in this service, so an enum here would accumulate values that
    # are meaningful for one resource and inapplicable to the rest — the
    # cohesiveness problem the Backward Compatibility standard describes
    # under "Sharing enums" — and each new value would force an SDK
    # regeneration on callers who can never encounter it. Clients MUST treat
    # an unrecognised value as an unspecified conflict and fall back to
    # `Message`.
    #
    # Values in use today:
    #
    # From the campaign asset activation path. Every one of these is decided
    # before the operation returns, so a caller that receives one knows
    # nothing was started.
    #
    # These two are thrown by `DeactivateCampaignAsset`, which refuses one
    # asset outright. `StartCampaignAssetActivationTask` reports the same
    # two causes **per asset** as a FAILED task entry instead of throwing,
    # because one bad identifier must not refuse the twenty-four good ones
    # beside it — so the spellings are deliberately identical to
    # `CampaignAssetStateReason`'s, letting a client match one string
    # whichever way the refusal arrived. The two types evolve independently
    # on purpose: this is an open string shared by every resource, that is a
    # closed enum owned by one operation.
    #
    # - `ASSET_START_IN_PROGRESS` — the asset is already being started, or
    #   another
    #   caller changed it during this request. Retryable once the outcome is visible.
    # - `PREREQUISITE_ASSET_NOT_ACTIVE` — this asset embeds output from
    #   another asset
    #   that is not live. `ResourceId` carries that asset's identifier.
    #
    # From the prerequisite edges between a campaign's assets — an email
    # that embeds its landing page's URL. Both refuse the whole request and
    # write nothing.
    #
    # - `PREREQUISITE_ASSET_MISSING` — from `BatchCreateCampaignAsset`: an
    #   entry's blueprint embeds another
    #   blueprint's output, and that blueprint is neither named in the same request nor already an asset
    #   on the campaign. Retry with it in the request. `ResourceId` carries the missing blueprint's
    #   identifier.
    # - `ASSET_HAS_DEPENDENTS` — from `DeleteCampaignAsset`: another asset
    #   on the campaign embeds this
    #   asset's output, so deleting it would leave that asset unactivatable. Delete the dependents first.
    #   The message names them.
    #
    # `CAMPAIGN_COMPLETED` — the campaign is complete (the UTC date is
    # after its `EndOn`), so it and its assets are read-only. Refuses
    # `UpdateCampaign`, `BatchCreateCampaignAsset`, `UpdateCampaignAsset`,
    # `DeleteCampaignAsset` and `StartCampaignAssetActivationTask`; never
    # `DeactivateCampaignAsset`. **Not retryable, and not fixable** —
    # `EndOn` cannot be moved once it has passed, so nothing the caller does
    # will make the write succeed. `ResourceId` carries the campaign
    # identifier.
    #
    # ⚠️ This is the one conflict reason whose condition **never
    # clears**, which sits awkwardly with `ConflictException` promising a
    # state that may change. It is a conflict rather than a validation
    # failure because the request is well formed and would have succeeded a
    # moment earlier — the resource's state is what refuses it, which is
    # what this exception is for. Contrast `ASSET_NOT_STARTABLE`, which
    # moved to `ValidationException` precisely because it is a property of
    # the asset's *type* rather than of its state.
    #
    # ⚠️ **`COMPLETED` also exists as a `CampaignAssetExportTaskStatus`
    # value, on a different axis.** That one means an export archive
    # finished assembling. The two are unrelated and must not be unified.
    #
    # `CAMPAIGN_HAS_ACTIVE_ASSETS` — from `DeleteCampaign`: at least one
    # of the campaign's assets is live, and deleting the campaign would
    # orphan what the delivery platform still serves or sends. Deactivate
    # those assets with `DeactivateCampaignAsset`, then retry. The message
    # names them. `ResourceId` carries the campaign identifier.
    #
    # `CAMPAIGN_ACTIVATION_IN_PROGRESS` — from
    # `StartCampaignAssetActivationTask` and `DeleteCampaign`, refusing the
    # whole request: one activation task runs on a campaign at a time.
    # `ResourceId` carries the **holding task's id**, so a caller can poll
    # `GetCampaignAssetActivationTask` rather than guess. Retryable once
    # that task reaches a terminal status.
    #
    # `SERVICE_LINKED_ROLE_DELETION_IN_PROGRESS` — from
    # `StartCampaignAssetActivationTask`, refusing the whole request: this
    # service's service-linked role is being deleted, so no asset may go
    # live. Not a lease conflict: `ResourceId` is unset and there is no task
    # to poll. Retryable after a short wait; if the role was deleted, the
    # next activation recreates it.
    #
    # `LAYOUT_LOCKED_AFTER_ACTIVATION` — from `UpdateCampaignAsset`,
    # refusing a `Layout` change on a multi-layout asset that has activated
    # successfully at least once (DG-044). The published object is that
    # layout's, so switching would leave the asset describing a layout that
    # is not the one live. **Not fixable**: the asset keeps its layout for
    # life. A failed activation does not lock it. Re-sending the layout
    # already selected is not a change and is accepted. `ResourceId` carries
    # the asset identifier.
    #
    # `ASSET_START_IN_PROGRESS` — also from `UpdateCampaignAsset`,
    # refusing any edit to an asset the campaign's running activation task
    # has accepted and not yet finished: the run publishes the content it
    # read, so an edit accepted mid-run would either be published
    # unvalidated or never published. Nothing is written. Retryable once the
    # asset's outcome on the task (`GetCampaignAssetActivationTask`) is
    # terminal; the asset's siblings may still be running. `ResourceId`
    # carries the asset identifier.
    #
    # `ASSET_ALREADY_ACTIVE` — from `UpdateCampaignAsset`, refusing any
    # change to a live email or social post, content or schedule. Deactivate
    # it first; the next activation sends everything current. Landing pages
    # and documents are edited live and converge by re-activation.
    # `ResourceId` carries the asset identifier.
    #
    # `ASSET_NOT_DEACTIVATABLE` — from `DeactivateCampaignAsset`, for an
    # asset that can't be stopped: a document, banner or landing page until
    # the campaign has completed, when it becomes removable. Until then,
    # update it and activate it again. `ResourceId` carries the asset
    # identifier.
    #
    # `ASSET_HAS_LOCKED_SENDS` — from `DeactivateCampaignAsset`, within an
    # hour of the asset's send (a social post's publish), when it can no
    # longer be withdrawn. `ASSET_ALREADY_DELIVERED` — the same, once that
    # time has passed: a sent email or a published post cannot be recalled.
    # Neither is retryable.
    #
    # Three values were removed with the campaign lifecycle and the singular
    # activate, and none should be re-added here:
    #
    # - `CAMPAIGN_NOT_STARTED` — a campaign has no state to be started out
    #   of.
    # - `ASSET_NOT_STARTABLE` — moved to `ValidationException`, with no
    #   reason. The
    #   value's own documentation said it was "not retryable and not fixable: it is a
    #   property of the asset's type", and `ConflictException` promises a state that
    #   may change. The gate itself stays — deleting it lets a download-only asset
    #   into a task with no dispatch arm, which would succeed and do nothing.
    # - `ASSET_START_UNCONFIRMED` — described a state that no longer
    #   occurs. DG cannot
    #   be more idempotent than a platform whose social create has no idempotency
    #   key, so an ambiguous hand-over is now an ordinary failure carrying
    #   `INTERNAL_ERROR`. Holding the asset in a distinct state bought a
    #   guarantee that was never real, and had no exit.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Input for CreateCampaign operation.
  class CreateCampaignRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The campaign template this campaign draws its assets from.
    #
    # Binds the campaign to a single source template: every asset must come
    # from this template's asset templates, and one from another template is
    # refused at `BatchCreateCampaignAsset`. Immutable once set. Every
    # campaign has one: a campaign's language and its assets' blueprints
    # both come from its template.
    #
    # Templates are AWS-authored and read-only — they are discovered
    # through `SearchCampaignTemplates` and `GetCampaignTemplate`, and there
    # is no create, update or delete operation for one.
    #
    # The template's id only: a campaign template has no ARN (DG-084). The
    # member keeps the `Id` name, which is the convention for referencing
    # another resource from a body.
    member campaign_template_id : ::String, "CampaignTemplateId", required: true

    # The address every email of this campaign is sent from.
    #
    # Printable ASCII only, with no spaces or line breaks, or field code
    # `PATTERN_MISMATCH`. Then three rules, all checked when the sender is
    # set. Its domain must exactly match, ignoring case, the domain of the
    # partner's alliance lead email in AWS Partner Central (a subdomain does
    # not), or field code `SENDER_DOMAIN_NOT_ALLIANCE_LEAD`. Then, for a
    # sender at example.com, DNS must hold the CNAME
    # `dkim._domainkey.example.com` → `dkim._domainkey.md02.com` (field
    # code `SENDER_DOMAIN_DKIM_MISSING`) and a DMARC record, one TXT
    # `_dmarc.example.com` starting `v=DMARC1` with a `p` of `none`,
    # `quarantine` or `reject` (field code `SENDER_DOMAIN_DMARC_MISSING`).
    # Both DNS codes are reported together when both records are missing.
    #
    # A partner who can't satisfy them can't set a sender, so can't run
    # email campaigns. A shared mail provider's domain, such as gmail.com,
    # can't carry the records. Optional here: a campaign with no sender can
    # be created and edited, but its email assets cannot be activated until
    # one is set.
    member sender_email : ::String, "SenderEmail"

    # The URL of the partner's privacy policy, linked from every email and
    # landing page footer. Optional here: a campaign whose emails or landing
    # pages show it cannot activate them until one is set.
    member privacy_policy_url : ::String, "PrivacyPolicyUrl"

    # The partner's physical postal address, shown in every email footer and
    # as a landing page's contact line. Optional here: an email that shows
    # it cannot activate until one is set. A landing page that shows it
    # publishes it empty when it is unset, and a document's footer then
    # prints the partner's name alone.
    member partner_address : ::String, "PartnerAddress"

    # The partner's badge — a tier or designation badge from AWS Partner
    # Badge Manager — shown in every badge slot of the campaign's emails,
    # landing pages and documents. Optional: until one is set, every badge
    # slot shows the Standalone AWS Partner badge.
    #
    # A PNG or JPEG of at most 2 MB, staged like an asset image and checked
    # the same way: it must have passed the staging scan (`SCAN_REJECTED`,
    # or `SCAN_IN_PROGRESS` while it is pending), and its bytes must be the
    # format its name says (`IMAGE_FORMAT_NOT_SUPPORTED`). Any shape is
    # accepted: a badge is drawn whole, never cropped. Content moderation
    # judges it when an asset that shows it is activated.
    member partner_badge : AWS::PartnerCentralMarketing::FileRef, "PartnerBadge"

    # The campaign's send audience — a CSV of recipient email addresses.
    #
    # The campaign's *target*: who the campaign is sent to, as distinct from
    # a `CampaignAsset`, which is the content that is sent. It sits on the
    # campaign and not on the activation call because a partner assembles it
    # in the same wizard flow that sets the name and the dates — and
    # because attaching it here means it is validated, staged and resolved
    # to a count before anything is activated, rather than at the last
    # click.
    #
    # Required format: a header row naming the email column `Email`,
    # `E-mail`, `Email Address` or `E-mail Address` — compared without
    # case, spaces or punctuation. Other columns are permitted and ignored,
    # and with two email columns the first is used. A file without such a
    # header is refused with field code `EMAIL_COLUMN_MISSING`: the address
    # column is never guessed. The rows reach the delivery platform's
    # importer as the partner wrote them — a partner's audience is never
    # rewritten.
    #
    # At most 5 MB, checked against the object's size before anything is
    # copied, and at most 10,000 distinct addresses, refused with
    # `RECIPIENT_LIST_TOO_LARGE`. A file with no valid address at all is
    # refused with `RECIPIENT_LIST_EMPTY`; otherwise rows without a usable
    # address are not a refusal: they are skipped and counted, and
    # `GetCampaign` reports the counts. Optional here, because a campaign is
    # a container and holds no state to be incomplete in — but an email
    # asset cannot be activated without it, so the requirement moved to the
    # point of activation.
    #
    # Editable at any time, and an edit reaches the delivery platform only
    # when an asset is activated after it. Each email activation loads the
    # audience into a contact list of its own, so an address taken off the
    # file is not sent to by the next activation.
    #
    # The bytes are write-only. No response returns a URL or an `S3Uri` for
    # this file; `GetCampaign` returns the scan verdict, when the list was
    # attached and how its rows resolved, and nothing more.
    member email_target : AWS::PartnerCentralMarketing::FileRef, "EmailTarget"

    # Engagement groups whose contacts the campaign's emails will also go
    # to: the `Id`s `ListEngagementGroups` returns (AWS Partner Central
    # Selling). 1–10, each named once.
    #
    # Each group is named once: a repeated id is refused with field code
    # `INVALID_VALUE`. Not checked against your groups when saved.
    # StartCampaignAssetActivationTask resolves them to recipients. On a
    # stage that can't resolve groups yet, Start refuses an email while
    # groups are set (`ENGAGEMENT_GROUPS_UNAVAILABLE`), rather than send to
    # `EmailTarget` alone.
    member email_target_engagement_group_ids : ::Array(::String), "EmailTargetEngagementGroupIds"

    # Advisory targeting metadata. Refined later, and not validated here.
    member target_audience : AWS::PartnerCentralMarketing::TargetAudience, "TargetAudience"

    # What the partner expects the campaign to cost.
    member estimated_budget : AWS::PartnerCentralMarketing::MonetaryValue, "EstimatedBudget"

    # The campaign's total budget.
    member total_budget : AWS::PartnerCentralMarketing::MonetaryValue, "TotalBudget"

    # The first day of the campaign's run window. Not after `EndOn`
    # (`ValidationException`, `INVALID_VALUE`).
    member start_on : ::String, "StartOn"

    # The last day of the campaign's run window, inclusive and in UTC. Not
    # in the past: the campaign completes at the UTC midnight after it (see
    # `CampaignState`). A scheduled send must fall on or before it.
    #
    # Optional here, but required before any asset activates: until it is
    # set, GetCampaign's `ActivationIssues` reports `END_ON_MISSING` and
    # StartCampaignAssetActivationTask refuses (`CAMPAIGN_INCOMPLETE`). Set
    # it with UpdateCampaign.
    member end_on : ::String, "EndOn"

    # Idempotency token. Same token within 24h returns existing resource.
    member client_token : ::String, "ClientToken"

    # Tags to apply at creation.
    #
    # Tag-on-create rather than create-then-tag is a Tagris requirement, not
    # a convenience: it is what lets a tag-based access control policy
    # govern the creation itself. A campaign created untagged and tagged a
    # moment later is briefly outside any such policy.
    #
    # A key beginning `aws:` (any case) is reserved for AWS-applied system
    # tags and is refused with `ValidationException`, as is a key repeated
    # in the list; nothing is created. The tags are recorded before the
    # campaign is written, so a create that cannot record them fails and
    # creates nothing. A retry with the same `ClientToken` returns the
    # campaign the first attempt created and does not re-apply tags — use
    # `TagResource` to change them afterwards. `ListTagsForResource` returns
    # them.
    member tags : ::Array(AWS::PartnerCentralMarketing::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", campaign_template_id="
      @campaign_template_id.inspect(io)
      io << ", sender_email="
      io << "[REDACTED]"
      io << ", privacy_policy_url="
      @privacy_policy_url.inspect(io)
      io << ", partner_address="
      io << "[REDACTED]"
      io << ", partner_badge="
      @partner_badge.inspect(io)
      io << ", email_target="
      @email_target.inspect(io)
      io << ", email_target_engagement_group_ids="
      @email_target_engagement_group_ids.inspect(io)
      io << ", target_audience="
      @target_audience.inspect(io)
      io << ", estimated_budget="
      @estimated_budget.inspect(io)
      io << ", total_budget="
      @total_budget.inspect(io)
      io << ", start_on="
      @start_on.inspect(io)
      io << ", end_on="
      @end_on.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Output for CreateCampaign.
  class CreateCampaignResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The new campaign's identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The new campaign's ARN.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # Input for CreateSocialConnectionAuthorizationUrl.
  #
  # Names a platform, not a connection: the same call serves a first
  # connect, connecting another account, and re-authorizing an expired one.
  # Which of those it was is decided by the account the partner consents
  # with, and shows up in ListSocialConnections afterwards. Writes nothing
  # in this service.
  class CreateSocialConnectionAuthorizationUrlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Catalog the connection belongs to.
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # Social platform to authorize.
    member platform : (AWS::PartnerCentralMarketing::Platform | ::String), "Platform", converter: AWS::PartnerCentralMarketing::Converters::Platform, required: true

    define_shape_methods
  end

  # Output for CreateSocialConnectionAuthorizationUrl.
  class CreateSocialConnectionAuthorizationUrlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Social platform the URL authorizes.
    member platform : (AWS::PartnerCentralMarketing::Platform | ::String), "Platform", converter: AWS::PartnerCentralMarketing::Converters::Platform, required: true

    # **Required.**
    # Fresh single-use URL the partner visits to grant authorization.
    member authorization_url : ::String, "AuthorizationUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " platform="
      @platform.inspect(io)
      io << ", authorization_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The customer segment a campaign template is written for. Clients must
  # tolerate values added later.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::CustomerSegment, CustomerSegment,
    {Enterprise, "ENTERPRISE", "Enterprise customers."},
    {Smb, "SMB", "Small and medium-sized businesses."},
    {PublicSector, "PUBLIC_SECTOR", "Public sector customers."},
    {Isv, "ISV", "Independent software vendors."},
  )

  # Input for DeactivateCampaignAsset.
  class DeactivateCampaignAssetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The asset identifier.
    member campaign_asset_identifier : ::String, "CampaignAssetIdentifier", required: true

    define_shape_methods
  end

  # Output for DeactivateCampaignAsset.
  #
  # Synchronous, so the outcome of the stop is this response — there is no
  # `lastDeactivationStatus`, and its absence is not an oversight.
  # Activation is asynchronous and its outcome arrives long after the
  # response, which is why that one has to be persisted where a partner can
  # read it later.
  class DeactivateCampaignAssetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The asset's lifecycle position — INACTIVE once the stop is
    # confirmed.
    member state : (AWS::PartnerCentralMarketing::CampaignAssetState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetState, required: true

    # How the most recent *activation* attempt ended, which a stop does not
    # change. Read with state, it is what separates a stopped asset
    # (INACTIVE + SUCCEEDED) from one never activated (INACTIVE, this member
    # absent). Omitted until a first activation has been attempted.
    member last_activation_status : (AWS::PartnerCentralMarketing::AttemptStatus | ::String), "LastActivationStatus", converter: AWS::PartnerCentralMarketing::Converters::AttemptStatus

    # Why the asset sits where it does. Present when LastActivationStatus is
    # FAILED, or on a deliberate INACTIVE.
    member state_reason : (AWS::PartnerCentralMarketing::CampaignAssetStateReason | ::String), "StateReason", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetStateReason

    define_shape_methods
  end

  # Input for DeleteCampaignAsset operation.
  class DeleteCampaignAssetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The asset identifier.
    member campaign_asset_identifier : ::String, "CampaignAssetIdentifier", required: true

    define_shape_methods
  end

  # Input for DeleteCampaign.
  class DeleteCampaignRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign to delete.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    define_shape_methods
  end

  # Input for DeleteSocialConnection.
  class DeleteSocialConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Catalog the connection belongs to.
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # Identifier or ARN of the social connection to delete.
    member identifier : ::String, "Identifier", required: true

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # What the delivery platform did with an artifact it accepted.
  #
  # Distinct from `LastActivationStatus`, which reports the hand-over *to*
  # the platform. Once DG has the mailing armed, the hand-over `SUCCEEDED`;
  # whether the platform then delivered is this member's business, and the
  # two genuinely diverge — `LastActivationStatus = SUCCEEDED` with
  # `DeliveryStatus = FAILED` is an ordinary combination, not a
  # contradiction.
  #
  # **EMAIL and SOCIAL_POST only.** Landing pages and documents have no
  # delivery event at all.
  #
  # `PENDING` until the platform shows the outcome. An email is `DELIVERED`
  # once the platform reports it sent, and `FAILED` when the platform
  # reports the send failed. A social post is `DELIVERED` once the platform
  # has published it. A social post is never reported `FAILED` by an
  # observation alone, because the platform retries a failed post. A send
  # that has not resolved a day after its scheduled time stays `PENDING`
  # while it is investigated, and is reported `FAILED` only if it will not
  # go out. A `FAILED` asset can be deactivated and activated again to
  # retry. See campaign-asset-design.md section 6.4.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::DeliveryStatus, DeliveryStatus,
    {Pending, "PENDING", "Accepted for delivery, not yet delivered."},
    {Delivered, "DELIVERED", "Delivered. The email was sent, or the social post was published."},
    {Failed, "FAILED", "The platform attempted delivery and failed. A state reason says why."},
  )

  # The campaign's attached recipient list, as read — metadata only.
  #
  # No URL and no `S3Uri`, presigned or otherwise. The file is a list of
  # email addresses belonging to people who are not the partner, so there is
  # no read path for the bytes at all; what a caller needs is whether the
  # list was accepted and how many recipients it resolved to.
  #
  # The three counts describe the file as it was read when attached. They
  # are absent for a list attached before the service began reading lists at
  # upload.
  class EmailTargetDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The scan verdict for the attached list.
    member scan_status : (AWS::PartnerCentralMarketing::ScanStatus | ::String), "ScanStatus", converter: AWS::PartnerCentralMarketing::Converters::ScanStatus

    # When the list was attached.
    member attached_at : ::Time, "AttachedAt", converter: AWS::JSON::EpochSecondsConverter

    # Distinct usable addresses — the recipients an email activation sends
    # to.
    member valid_count : ::Int32, "ValidCount"

    # Rows skipped because their email cell is not a usable address.
    member rejected_count : ::Int32, "RejectedCount"

    # Rows repeating an address already counted. Not an error: each address
    # is sent to once.
    member duplicate_count : ::Int32, "DuplicateCount"

    # The display name of the uploaded file, as the partner named it, with
    # no path: for example `Q4 leads.csv`. Absent for a list attached before
    # the service kept the name. There is no link to the file: the list is
    # never downloadable from the campaign.
    member file_name : ::String, "FileName"

    define_shape_methods
  end

  # The kind of a template field, carrying that kind's constraints,
  # placeholder or default. One discriminator instead of a separate kind enum,
  # constraints blob and preset value, so kind and constraints cannot
  # disagree. Read-only — templates are AWS-authored; the service validates
  # each partner value against it.
  #
  # A URL the partner types is not a distinct kind: it is text with a URL
  # pattern, and its link role is carried by the layout placeholder. The same
  # holds for a colour, which is text with a hex-colour pattern. A link to
  # another of the campaign's assets, whose URL DG writes at activation, is
  # `AssetLink`.
  module FieldType
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::PartnerCentralMarketing::TextFieldType},
        {as_rich_text, Variants::RichText, AWS::PartnerCentralMarketing::RichTextFieldType},
        {as_image, Variants::Image, AWS::PartnerCentralMarketing::ImageFieldType},
        {as_asset_link, Variants::AssetLink, AWS::PartnerCentralMarketing::AssetLinkFieldType},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A plain-text field.
      class Text
        getter value : AWS::PartnerCentralMarketing::TextFieldType

        def initialize(@value : AWS::PartnerCentralMarketing::TextFieldType)
        end

        include Readers
        override_variant_reader(as_text, AWS::PartnerCentralMarketing::TextFieldType)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Text")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A field whose value is a constrained HTML fragment.
      class RichText
        getter value : AWS::PartnerCentralMarketing::RichTextFieldType

        def initialize(@value : AWS::PartnerCentralMarketing::RichTextFieldType)
        end

        include Readers
        override_variant_reader(as_rich_text, AWS::PartnerCentralMarketing::RichTextFieldType)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("RichText")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An image field.
      class Image
        getter value : AWS::PartnerCentralMarketing::ImageFieldType

        def initialize(@value : AWS::PartnerCentralMarketing::ImageFieldType)
        end

        include Readers
        override_variant_reader(as_image, AWS::PartnerCentralMarketing::ImageFieldType)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Image")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A link to another asset on the same campaign. The partner chooses
      # which asset, by `LinkedAssetId`; at activation DG writes that asset's
      # public URL into the field. A landing page's download button is one,
      # naming a `DOCUMENT`.
      class AssetLink
        getter value : AWS::PartnerCentralMarketing::AssetLinkFieldType

        def initialize(@value : AWS::PartnerCentralMarketing::AssetLinkFieldType)
        end

        include Readers
        override_variant_reader(as_asset_link, AWS::PartnerCentralMarketing::AssetLinkFieldType)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("AssetLink")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Text | Variants::RichText | Variants::Image | Variants::AssetLink | Unknown

    define_variant_factories(
      {text, Text, AWS::PartnerCentralMarketing::TextFieldType},
      {rich_text, RichText, AWS::PartnerCentralMarketing::RichTextFieldType},
      {image, Image, AWS::PartnerCentralMarketing::ImageFieldType},
      {asset_link, AssetLink, AWS::PartnerCentralMarketing::AssetLinkFieldType},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Text"      then Variants::Text.new(::AWS::Core::CBOR.read_value(decoder, AWS::PartnerCentralMarketing::TextFieldType))
                 when "RichText"  then Variants::RichText.new(::AWS::Core::CBOR.read_value(decoder, AWS::PartnerCentralMarketing::RichTextFieldType))
                 when "Image"     then Variants::Image.new(::AWS::Core::CBOR.read_value(decoder, AWS::PartnerCentralMarketing::ImageFieldType))
                 when "AssetLink" then Variants::AssetLink.new(::AWS::Core::CBOR.read_value(decoder, AWS::PartnerCentralMarketing::AssetLinkFieldType))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FieldType", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FieldType", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A value-only update to one email template field. The write counterpart
  # of CampaignAssetFieldValue: it carries just the addressing key and the
  # new value, never the service-owned schema.
  class FieldValueInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The field to update; must match a FieldId in the asset's stored
    # schema.
    member field_id : ::String, "FieldId", required: true

    # The new value. Omit to clear the field.
    member value : AWS::PartnerCentralMarketing::TemplateFieldValue::Type, "Value", converter: AWS::PartnerCentralMarketing::TemplateFieldValue

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " field_id="
      @field_id.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Concrete file format of a rendered or downloadable artifact.
  #
  # DG-030 added `HTML` and `IMAGE` so one enum covers both the
  # download-only office formats and the formats the service renders itself.
  # Before that, an asset carried an ad-hoc `HTML | PDF` and a template
  # entry an ad-hoc `HTML | PDF | IMAGE`, and the two disagreed with each
  # other.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::FileFormat, FileFormat,
    {Pdf, "PDF", "PDF format."},
    {Docx, "DOCX", "DOCX value."},
    {Pptx, "PPTX", "PPTX value."},
    {Html, "HTML", "HTML value — a service-rendered email body or hosted page."},
    {Image, "IMAGE", "IMAGE value — a raster image (banner ad, social graphic)."},
  )

  # A reference to a partner-supplied file in the Partner Central file
  # staging bucket.
  #
  # The URI must be `s3://{stagingBucket}/{callerAccountId}/…`, where the
  # account id segment equals the caller's session-derived account — never
  # an account named in the request body. A mismatch is refused
  # `FILE_REFERENCE_NOT_OWNED`; any other bucket, `FILE_REFERENCE_INVALID`.
  #
  # `VersionId` is required: the staging bucket is versioned, and the
  # service takes exactly the version the upload returned, so a later upload
  # to the same key cannot change what was referenced. The service copies
  # that version into storage it controls and pins the copy for scanning and
  # processing.
  class FileRef
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The `s3://` location of the file.
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # The version of the object to take: the `VersionId` the staging upload
    # returned.
    member version_id : ::String, "VersionId", required: true

    define_shape_methods
  end

  # Input for GetCampaignAssetActivationTask.
  class GetCampaignAssetActivationTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign whose current task to read. This addresses the task, and
    # also authorizes the call.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    define_shape_methods
  end

  # Output for GetCampaignAssetActivationTask: the campaign's most recent
  # task.
  class GetCampaignAssetActivationTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign's id. Canonical: because `CampaignIdentifier` accepts an
    # id or an ARN, echoing this tells a caller who passed an ARN what the
    # id is. The task's own id is `TaskId`.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # Opaque correlation value for the task. Echoed so a caller can tell the
    # task it started from a later one that superseded it. Never an input:
    # the campaign is what addresses a task, because a campaign has at most
    # one.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The task's status over every asset it names, refused ones included:
    # one refused and one succeeded is PARTIAL_FAILURE.
    member task_status : (AWS::PartnerCentralMarketing::CampaignAssetActivationTaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetActivationTaskStatus, required: true

    # **Required.**
    # When the task was created.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # One entry per asset the request named, in the order named. An asset
    # refused up front is FAILED from the first response, with its reason.
    member assets : ::Array(AWS::PartnerCentralMarketing::CampaignAssetActivationOutcome), "Assets", required: true

    # When the task reached a terminal status. Absent while IN_PROGRESS.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Input for GetCampaignAssetExportTask.
  #
  # Takes the catalog, the owning campaign, and the export task identifier.
  # The campaign identifier is required so the operation can be authorized
  # on the task's owning campaign/{CampaignId}: the task is addressable by
  # its id within the caller's partition, but the campaign is not derivable
  # from the task id alone at authorization time.
  class GetCampaignAssetExportTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign that owns the export task. Accepts the campaign id or
    # ARN. Required so the read is authorized on campaign/{CampaignId}; the
    # task must belong to this campaign or the request resolves to
    # not-found.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The export task to retrieve: the `Id` StartCampaignAssetExportTask
    # returned (`etsk-…`).
    #
    # An id only. An export task has no ARN: none is returned, recorded or
    # authorized on (the read authorizes on its campaign), so there is no
    # ARN to accept (DG-063 D-35).
    member campaign_asset_export_task_identifier : ::String, "CampaignAssetExportTaskIdentifier", required: true

    define_shape_methods
  end

  # Output for GetCampaignAssetExportTask.
  class GetCampaignAssetExportTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The export task identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The task's state.
    member status : (AWS::PartnerCentralMarketing::CampaignAssetExportTaskStatus | ::String), "Status", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetExportTaskStatus, required: true

    # When the task was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Presigned GET URL for the ZIP archive. Present only when status is
    # COMPLETED. Freshly minted on each call and short-lived (<=15 minutes).
    member download_url : ::String, "DownloadUrl"

    # When DownloadUrl expires. Present only when status is COMPLETED.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Why the task failed. Present only when status is FAILED.
    member failure_reason : AWS::PartnerCentralMarketing::CampaignAssetExportFailureReason, "FailureReason"

    define_shape_methods
  end

  # Input for GetCampaignAsset operation.
  class GetCampaignAssetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The asset identifier.
    member campaign_asset_identifier : ::String, "CampaignAssetIdentifier", required: true

    define_shape_methods
  end

  # Output for GetCampaignAsset.
  class GetCampaignAssetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset resource.
    member asset : AWS::PartnerCentralMarketing::CampaignAsset, "Asset", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " asset="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for GetCampaign operation.
  class GetCampaignRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    define_shape_methods
  end

  # Output for GetCampaign.
  class GetCampaignResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign.
    member campaign : AWS::PartnerCentralMarketing::Campaign, "Campaign", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for GetCampaignTemplate.
  class GetCampaignTemplateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign template's id. A campaign template has no ARN (DG-084).
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Output for GetCampaignTemplate.
  class GetCampaignTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign template, including its asset templates.
    member campaign_template : AWS::PartnerCentralMarketing::CampaignTemplate, "CampaignTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An image field's constraints and default.
  class ImageFieldType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum accepted file size in bytes.
    member max_size_bytes : ::Int64, "MaxSizeBytes"

    # Accepted image formats.
    member allowed_formats : ::Array((AWS::PartnerCentralMarketing::ImageFormat | ::String)), "AllowedFormats", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::ImageFormat)

    # The AWS-authored image the asset uses until the partner sets one:
    # shown in previews and published in an empty slot of an email, landing
    # page, banner ad or social post. It fills a required image field. A
    # document leaves an empty image slot blank.
    member default_value : AWS::PartnerCentralMarketing::LayoutPreview, "DefaultValue"

    # The image size, in pixels, that fills this slot and prints sharply,
    # for example 1920 x 301 for a full-width header. Shown to the partner
    # as "Recommended: W x H px".
    #
    # Present, together with `RecommendedHeightPixels`, on document (PDF)
    # image slots only, where the slot is a fixed rectangle. Such a slot is
    # always filled: the image is scaled to cover it, centred, and clipped
    # to it, the same as CSS `object-fit: cover`. An image whose shape is
    # too far from W:H is refused with `IMAGE_ASPECT_RATIO_MISMATCH`; one
    # narrower than W is accepted. A slot showing the partner's logo or
    # badge, and a slot without the two members (every slot from before
    # sizes existed), fits the image inside instead (`object-fit: contain`):
    # a logo or a badge is never cropped. Email and landing-page image slots
    # are laid out by HTML and carry neither.
    member recommended_width_pixels : ::Int32, "RecommendedWidthPixels"

    # The image height, in pixels, that fills this slot. Present exactly
    # when `RecommendedWidthPixels` is.
    member recommended_height_pixels : ::Int32, "RecommendedHeightPixels"

    define_shape_methods
  end

  # An accepted image format.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::ImageFormat, ImageFormat,
    {Png, "PNG", "PNG value."},
    {Jpeg, "JPEG", "JPEG value."},
  )

  # Industry shape.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::Industry, Industry,
    {FinancialServices, "FINANCIAL_SERVICES", "FINANCIAL_SERVICES value."},
    {Healthcare, "HEALTHCARE", "HEALTHCARE value."},
    {Manufacturing, "MANUFACTURING", "MANUFACTURING value."},
    {Retail, "RETAIL", "RETAIL value."},
    {MediaEntertainment, "MEDIA_ENTERTAINMENT", "MEDIA_ENTERTAINMENT value."},
    {Energy, "ENERGY", "ENERGY value."},
    {Education, "EDUCATION", "EDUCATION value."},
    {Government, "GOVERNMENT", "GOVERNMENT value."},
    {Telecommunications, "TELECOMMUNICATIONS", "TELECOMMUNICATIONS value."},
    {Automotive, "AUTOMOTIVE", "AUTOMOTIVE value."},
    {Insurance, "INSURANCE", "INSURANCE value."},
    {Other, "OTHER", "OTHER value."},
  )

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # Seconds before retry.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # An unexpected error occurred during the processing of the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # The format of a layout preview.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::LayoutFormat, LayoutFormat,
    {Html, "HTML", "An HTML layout skeleton."},
    {Pdf, "PDF", "A PDF layout skeleton."},
    {Image, "IMAGE", "A raster image."},
  )

  # Which page of a multi-page layout a preview serves.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::LayoutPageType, LayoutPageType,
    {Form, "FORM", "The page carrying the lead form."},
    {Confirmation, "CONFIRMATION", "The page shown after the form is submitted."},
  )

  # A rendering of an AWS-authored layout skeleton or placeholder image.
  #
  # The url is a stable, cache-friendly CloudFront URL rather than a
  # presigned GET, because the bytes are AWS marketing content that is
  # already public. The key's random segment is the object's only
  # protection, so the URL is a bearer credential for the object and is
  # withheld entirely while a template is not yet effective — see
  # CampaignTemplate.EffectiveDateBegin.
  class LayoutPreview
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The format of the referenced object.
    member format : (AWS::PartnerCentralMarketing::LayoutFormat | ::String), "Format", converter: AWS::PartnerCentralMarketing::Converters::LayoutFormat, required: true

    # **Required.**
    # A stable URL serving the object. Not presigned, so it does not expire.
    member url : ::String, "Url", required: true

    # Which page of a multi-page layout this is. Present only for
    # LANDING_PAGE, which genuinely has two layout objects — the page
    # carrying the form, and the confirmation page shown after submit —
    # and absent for every other category, which has one.
    #
    # A confirmation page is a second LAYOUT, never a second asset:
    # modelling it as its own asset would give it a lifecycle, an activation
    # and a state it does not have.
    member page_type : (AWS::PartnerCentralMarketing::LayoutPageType | ::String), "PageType", converter: AWS::PartnerCentralMarketing::Converters::LayoutPageType

    define_shape_methods
  end

  # Input for ListCampaignAssets operation.
  class ListCampaignAssetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # Maximum results per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Output for ListCampaignAssets operation.
  class ListCampaignAssetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of results.
    member items : ::Array(AWS::PartnerCentralMarketing::CampaignAssetSummary), "Items", required: true

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input for ListCampaigns operation.
  #
  # Filters combine with AND. Results are eventually consistent: a campaign
  # created, renamed or activated a moment ago can take up to a second to
  # appear with its current values. `GetCampaign` is strongly consistent.
  class ListCampaignsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # Only these campaigns, each named by its id or its campaign ARN. A
    # campaign that does not exist, was deleted, or whose ARN names another
    # account or catalog is left out rather than refused.
    member campaign_identifiers : ::Array(::String), "CampaignIdentifiers"

    # Only campaigns whose name contains this, compared case-insensitively.
    member name : ::String, "Name"

    # Only campaigns in one of these states.
    member states : ::Array((AWS::PartnerCentralMarketing::CampaignState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CampaignState)

    # The order of the results. Default: `CREATED_AT`, `DESCENDING`.
    member sort : AWS::PartnerCentralMarketing::CampaignSort, "Sort"

    # Maximum results per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token. Bound to the filters and sort it was issued for: a
    # request that changes `CampaignIdentifiers`, `Name`, `States` or `Sort`
    # between pages is refused with `ValidationException`. `MaxResults` may
    # change.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Output for ListCampaigns operation.
  class ListCampaignsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of results.
    member items : ::Array(AWS::PartnerCentralMarketing::CampaignSummary), "Items", required: true

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input for ListSocialConnections.
  class ListSocialConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Catalog to list connections from.
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # Restrict results to a single social platform.
    member platform : (AWS::PartnerCentralMarketing::Platform | ::String), "Platform", converter: AWS::PartnerCentralMarketing::Converters::Platform

    # Maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token from a previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Output for ListSocialConnections.
  class ListSocialConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The social connections for this partner and catalog.
    member items : ::Array(AWS::PartnerCentralMarketing::SocialConnectionSummary), "Items", required: true

    # Pagination token for the next page, absent on the last page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input for ListTagsForResource.
  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource whose tags should be returned.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # Output for ListTagsForResource.
  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource the tags belong to.
    member resource_arn : ::String, "ResourceArn", required: true

    # The tags currently applied. Absent rather than empty when the resource
    # carries no tags.
    member tags : ::Array(AWS::PartnerCentralMarketing::Tag), "Tags"

    define_shape_methods
  end

  # An amount of money in a named currency.
  #
  # The amount is a decimal string, not a float: a budget is exact, and
  # binary floating point cannot represent every two-decimal value. Mirrors
  # the Partner Central Selling API's `ExpectedCustomerSpend.Amount`.
  class MonetaryValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The amount, as a decimal string with at most two decimal places.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The ISO 4217 currency the amount is denominated in.
    member currency_code : ::String, "CurrencyCode", required: true

    define_shape_methods
  end

  # The campaign's partner badge, as read.
  class PartnerBadgeDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A presigned GET of the badge, which expires one hour after the read:
    # fetch it again with `GetCampaign` when it returns 403.
    member url : ::String, "Url", required: true

    # **Required.**
    # When the badge was set.
    member attached_at : ::Time, "AttachedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A partner's branding, read from their AWS Partner Central profile.
  #
  # The profile is the only source: a campaign carries no branding of its
  # own, so every campaign of a partner shows the same identity, vetted by
  # Partner Central. Edit it in Partner Central.
  class PartnerProfileBranding
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # When this branding was last read from Partner Central. Earlier than
    # the request when Partner Central could not be reached and Partner
    # Central Marketing answered from its last copy.
    member refreshed_at : ::Time, "RefreshedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The profile's display name.
    member display_name : ::String, "DisplayName"

    # The profile's website.
    member website_url : ::String, "WebsiteUrl"

    # The profile's logo URL, as AWS Partner Central serves it — the image
    # every asset of the campaign shows. Absent when the profile names none.
    #
    # Partner Central Marketing keeps no copy: the same URL is written into
    # a published landing page and email, and fetched when a document is
    # composed, so what a client renders from it is what is sent. Only a
    # document fetches the image: one it cannot fetch and draw fails that
    # asset with `INTERNAL_ERROR`, which a retry can clear. A landing page
    # or email links the URL as given, so a logo that does not load shows as
    # a broken image.
    member logo_url : ::String, "LogoUrl"

    define_shape_methods
  end

  # A value of the partner's AWS Partner Central profile that an asset field
  # shows, or that an asset needs before it can activate
  # (`ActivationIssue$PartnerProfileField`). Each names a member of
  # `PartnerProfileBranding`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::PartnerProfileField, PartnerProfileField,
    {DisplayName, "DISPLAY_NAME", "`PartnerProfileBranding$DisplayName`."},
    {WebsiteUrl, "WEBSITE_URL", "`PartnerProfileBranding$WebsiteUrl`."},
    {Logo, "LOGO", "`PartnerProfileBranding$LogoUrl`."},
    {WebsiteDomain, "WEBSITE_DOMAIN", "Derived: the host of `PartnerProfileBranding$WebsiteUrl`, lower-case, with\none leading `www.` removed (`https://www.example.com/x` gives\n`example.com`). The visible text of a link to the website."},
    {CopyrightLine, "COPYRIGHT_LINE", "Derived: `© {year} {DisplayName}. All rights reserved.`, the phrase in\nthe campaign's language. The year is the campaign's first activation, the\nyear of first publication."},
    {PartnerDetails, "PARTNER_DETAILS", "Derived: `{DisplayName} | {PartnerAddress}`, the partner's name and the\ncampaign's postal address. Absent until the campaign has an address."},
    {CopyrightAndDetails, "COPYRIGHT_AND_DETAILS", "Derived: `COPYRIGHT_LINE` and `PARTNER_DETAILS`, space-separated, for a\ndocument that carries both in one field."},
    {CopyrightYearLine, "COPYRIGHT_YEAR_LINE", "Derived: `© {year}. All rights reserved.`, the phrase in the campaign's\nlanguage, with no partner name. The year is the campaign's first\nactivation, as in `COPYRIGHT_LINE`. Always present: it needs no profile\nvalue."},
  )

  # Social platform a connection authorizes publishing on.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::Platform, Platform,
    {Facebook, "FACEBOOK", "Facebook."},
    {Linkedin, "LINKEDIN", "LinkedIn."},
    {X, "X", "X (formerly Twitter)."},
  )

  # A reference material that comes with a campaign template: a file the
  # partner downloads as-is.
  #
  # Not a blueprint: it carries no fields, cannot be instantiated, and is
  # not activated.
  #
  # Not the `ReferenceMaterial` resource deleted on 2026-09-22 (its six
  # operations, ARN and record are gone). That was partner-uploaded and
  # addressable; this is AWS-authored template content with no identity of
  # its own.
  class ReferenceMaterial
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The display name.
    member name : ::String, "Name", required: true

    # A stable public CDN URL for the file. AWS-authored content, so it is
    # not presigned and carries no expiry — the same treatment as
    # `LayoutPreview.url`, and withheld on the same condition: absent while
    # the template's `EffectiveDateBegin` is in the future.
    member url : ::String, "Url"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # The affected resource identifier.
    member resource_id : ::String, "ResourceId"

    # The affected resource type.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # A rich-text field's constraints and placeholder. Distinct from text
  # because the value is a markup fragment whose permitted tags are part of
  # the contract: a client needs the tag list to configure its editor, and
  # the service needs it to sanitize.
  class RichTextFieldType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The HTML tags permitted in the value. Anything else is stripped.
    member allowed_tags : ::Array(::String), "AllowedTags", required: true

    # Maximum accepted length of the markup fragment.
    member max_length : ::Int32, "MaxLength"

    # Example markup shown where the field is empty in a preview of the
    # asset, restricted to AllowedTags. Never the asset's value: it is not
    # set on the asset at create, does not fill a required field, and is
    # never published.
    member placeholder : ::String, "Placeholder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_tags="
      @allowed_tags.inspect(io)
      io << ", max_length="
      @max_length.inspect(io)
      io << ", placeholder="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The verdict of a file's malware and content-quality scan.
  #
  # A process with an outcome, not a resource with a lifecycle — hence
  # `Status`. A file is accepted and scanned afterwards, so `PENDING` is a
  # real, observable state rather than an internal one, and it is a refusal
  # at launch rather than something a launch waits on.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::ScanStatus, ScanStatus,
    {Pending, "PENDING", "The scan has not returned a verdict yet."},
    {Clean, "CLEAN", "The scan passed. Only now is a URL issued for the file."},
    {Rejected, "REJECTED", "The scan declined the file, or never returned a verdict before the\ndeadline."},
  )

  # Input for SearchCampaignTemplates.
  class SearchCampaignTemplatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox). AWS and Sandbox templates may differ.
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # Free-text query matched against the template's name and description.
    # Any word may match, and the last word matches as a prefix when it has
    # 3 or more characters, so `nov` finds Amazon Nova. A template whose
    # name holds the query as a phrase ranks first, then whole-word matches,
    # then prefix-only ones. Omit to browse the whole catalog. Text analysis
    # is derived from each template's own LanguageCode, never from the
    # language filter.
    member search_text : ::String, "SearchText"

    # Restrict to templates in these industries. Values within this member
    # are OR-ed; distinct facet members are AND-ed. Exact, case-sensitive
    # match.
    member industry : ::Array((AWS::PartnerCentralMarketing::Industry | ::String)), "Industry", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::Industry)

    # Restrict to templates with these campaign use cases. Values within
    # this member are OR-ed; distinct facet members are AND-ed. Exact,
    # case-sensitive match.
    member use_case : ::Array(::String), "UseCase"

    # Restrict to templates in these language(s), matched by each template's
    # `LanguageCode`. Values within this member are OR-ed; distinct facet
    # members are AND-ed. Narrows results; it does not reinterpret
    # SearchText.
    member language : ::Array((AWS::PartnerCentralMarketing::AssetLanguage | ::String)), "Language", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::AssetLanguage)

    # Restrict to templates promoting these AWS services. Values within this
    # member are OR-ed; distinct facet members are AND-ed. Exact,
    # case-sensitive match.
    member aws_services : ::Array(::String), "AwsServices"

    # Restrict to templates for these customer segments. Values within this
    # member are OR-ed; distinct facet members are AND-ed. A template that
    # names no customer segment matches every value.
    member customer_segments : ::Array((AWS::PartnerCentralMarketing::CustomerSegment | ::String)), "CustomerSegments", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CustomerSegment)

    # Restrict to templates with these themes. Values within this member are
    # OR-ed; distinct facet members are AND-ed. A template that names no
    # theme matches every value.
    member themes : ::Array((AWS::PartnerCentralMarketing::Theme | ::String)), "Themes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::Theme)

    # Restrict to templates in these collections. Values within this member
    # are OR-ed; distinct facet members are AND-ed. Omit for no restriction;
    # there is no default.
    member collection : ::Array((AWS::PartnerCentralMarketing::CampaignTemplateCollection | ::String)), "Collection", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CampaignTemplateCollection)

    # Maximum results per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Output for SearchCampaignTemplates.
  class SearchCampaignTemplatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Total count over the whole matching set, not just this page — for
    # "over N results" display.
    member total_results : ::Int32, "TotalResults", required: true

    # **Required.**
    # This page of template summaries.
    member campaign_templates : ::Array(AWS::PartnerCentralMarketing::CampaignTemplateSummary), "CampaignTemplates", required: true

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # When a sendable asset (`EMAIL`, `SOCIAL_POST`) sends. See
  # `UpdateCampaignAssetRequest$SendMode`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::SendMode, SendMode,
    {OnActivation, "ON_ACTIVATION", "The asset sends (a social post publishes) when its activation runs."},
    {Scheduled, "SCHEDULED", "The asset sends at its `ScheduledSendAt`."},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # The affected resource type.
    member resource_type : ::String, "ResourceType"

    # The exceeded quota code.
    member quota_code : ::String, "QuotaCode"

    # The service code.
    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # The request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # Authorization state of a social connection.
  #
  # The execution backend's view, plus one thing it does not report: a
  # Facebook connection with no Page reads `active` there but cannot post
  # (`PAGE_REQUIRED`). There is deliberately no "authorizing" value: a
  # connection exists only once consent has completed, so an unfinished
  # consent is simply not in the list.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::SocialConnectionStatus, SocialConnectionStatus,
    {Authorized, "AUTHORIZED", "The connection is usable for publishing."},
    {Expired, "EXPIRED", "The authorization no longer works and the partner must re-authorize.\nCovers both a lapsed token and access withdrawn on the platform side;\nremediation is identical in either case: re-authorize the same account,\nwhich keeps this connection and its id."},
    {PageRequired, "PAGE_REQUIRED", "A Facebook connection with no Page selected. Facebook posts go to a Page,\nso nothing can be posted through it. Reconnect Facebook and select a Page."},
  )

  # Summary of a social connection returned by ListSocialConnections.
  #
  # Carries no ARN (owner ruling 2026-10-05): a connection is addressed by
  # its `Id`. Social connections are not taggable, and every social
  # operation authorizes on its action rather than on a resource ARN.
  class SocialConnectionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the social connection.
    member id : ::String, "Id", required: true

    # **Required.**
    # Social platform this connection authorizes.
    member platform : (AWS::PartnerCentralMarketing::Platform | ::String), "Platform", converter: AWS::PartnerCentralMarketing::Converters::Platform, required: true

    # **Required.**
    # Authorization state.
    member status : (AWS::PartnerCentralMarketing::SocialConnectionStatus | ::String), "Status", converter: AWS::PartnerCentralMarketing::Converters::SocialConnectionStatus, required: true

    # The Facebook Page this connection publishes to. Absent where no Page
    # applies.
    member page_name : ::String, "PageName"

    # Display name of the account behind this connection. Absent when the
    # execution backend reports none.
    member account_name : ::String, "AccountName"

    # When the account was last authorized. Advances on every
    # re-authorization.
    member connected_at : ::Time, "ConnectedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the authorization lapses. Absent where the platform reports no
    # expiry (X never does). A connection past this time reads EXPIRED only
    # once the backend notices, so treat this as a warning date, not a
    # status.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", platform="
      @platform.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", page_name="
      @page_name.inspect(io)
      io << ", account_name="
      io << "[REDACTED]"
      io << ", connected_at="
      @connected_at.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # A sort direction.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Input for StartCampaignAssetActivationTask.
  class StartCampaignAssetActivationTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier, which also authorizes the call.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The assets to activate, in any order — the service derives the
    # dependency order and ignores the order given here.
    member campaign_asset_identifiers : ::Array(::String), "CampaignAssetIdentifiers", required: true

    # Idempotency token. Two requests carrying the same token are one
    # request, and the second returns the first one's task rather than
    # starting a second.
    #
    # The deduplication window is the **life of the task record**, not a
    # fixed number of hours: replaying a token after the task has expired
    # starts a new task. Stated because a caller would otherwise assume the
    # usual few-hour guarantee.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for StartCampaignAssetActivationTask: the task just created.
  class StartCampaignAssetActivationTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign's id. Canonical: because `CampaignIdentifier` accepts an
    # id or an ARN, echoing this tells a caller who passed an ARN what the
    # id is. The task's own id is `TaskId`.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # Opaque correlation value for the task. Echoed so a caller can tell the
    # task it started from a later one that superseded it. Never an input:
    # the campaign is what addresses a task, because a campaign has at most
    # one.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The task's status over every asset it names, refused ones included:
    # one refused and one succeeded is PARTIAL_FAILURE.
    member task_status : (AWS::PartnerCentralMarketing::CampaignAssetActivationTaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetActivationTaskStatus, required: true

    # **Required.**
    # When the task was created.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # One entry per asset the request named, in the order named. An asset
    # refused up front is FAILED from the first response, with its reason.
    member assets : ::Array(AWS::PartnerCentralMarketing::CampaignAssetActivationOutcome), "Assets", required: true

    # When the task reached a terminal status. Absent while IN_PROGRESS.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Input for StartCampaignAssetExportTask.
  class StartCampaignAssetExportTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign whose assets are exported. Accepts the campaign id or
    # ARN.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # Idempotency token. Two requests carrying the same token within the
    # dedup window are one request and return the same task id.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for StartCampaignAssetExportTask.
  #
  # Returns the newly created task id and its status, which is always
  # IN_PROGRESS on this synchronous return. Poll GetCampaignAssetExportTask
  # for the outcome.
  class StartCampaignAssetExportTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The export task identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The task's state, always IN_PROGRESS at creation.
    member status : (AWS::PartnerCentralMarketing::CampaignAssetExportTaskStatus | ::String), "Status", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetExportTaskStatus, required: true

    define_shape_methods
  end

  # A key-value pair applied to a resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Input for TagResource.
  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add or replace.
    member tags : ::Array(AWS::PartnerCentralMarketing::Tag), "Tags", required: true

    define_shape_methods
  end

  # Output for TagResource.
  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Advisory targeting metadata for a campaign.
  #
  # Describes who the campaign is *about*, and never drives a send — that
  # is `EmailTarget`. Nothing here is validated at create, because a partner
  # refines it across the wizard.
  class TargetAudience
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Target industries.
    member industries : ::Array((AWS::PartnerCentralMarketing::Industry | ::String)), "Industries", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::Industry)

    # Target company sizes.
    member company_sizes : ::Array((AWS::PartnerCentralMarketing::CompanySize | ::String)), "CompanySizes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralMarketing::Converters::CompanySize)

    # Target countries, as ISO 3166-1 alpha-2 codes.
    member countries : ::Array(::String), "Countries"

    define_shape_methods
  end

  # Layout section of a template field.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::TemplateFieldSection, TemplateFieldSection,
    {Header, "HEADER", "HEADER value."},
    {Body, "BODY", "BODY value."},
    {Footer, "FOOTER", "FOOTER value."},
  )

  # The value of a template field. Exactly one variant is set, matching the
  # field's type: text and RichText fields use text, image fields use
  # ImageReference (or, on a write, CampaignAssetImage), AssetLink fields use
  # LinkedAssetId.
  module TemplateFieldValue
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_image_reference, Variants::ImageReference, ::String},
        {as_linked_asset_id, Variants::LinkedAssetId, ::String},
        {as_campaign_asset_image, Variants::CampaignAssetImage, AWS::PartnerCentralMarketing::CampaignAssetImageSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Text value — for both text and RichText fields. A RichText value is
      # a markup fragment restricted to the field's AllowedTags.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Text")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Image reference (image fields).
      #
      # On a write, one of exactly two forms:
      # - the `s3://` URI of a file you staged in the Partner Central file
      #   staging bucket. It is scanned, then
      #   copied into this asset.
      # - the URL Build with AI returned for a suggested image, unchanged. It
      #   is copied into this asset and not
      #   scanned.
      # Any other URL is refused with `FILE_REFERENCE_INVALID`, including one a read returned: to keep the current
      # image, omit the field; to put it on another asset, use `CampaignAssetImage`.
      #
      # On a read, a URL the caller can fetch: an image in the asset's own
      # storage comes back as a presigned GET that expires one hour after the
      # read, so fetch it again with `GetCampaignAsset` when it returns 403;
      # an image already on DG's public CDN comes back as that stable URL. A
      # stored reference outside this asset's storage, or not a raster image,
      # is never signed, and the value is omitted. The signed URL serves the
      # image as its image type, whatever the upload declared.
      class ImageReference
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_image_reference, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ImageReference")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The asset an `AssetLink` field names: the id of an asset on the same
      # campaign, of the field's category. It is a prerequisite of this asset
      # while linked, so it activates first, this asset cannot start until it
      # is live, and it cannot be deleted.
      class LinkedAssetId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_linked_asset_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("LinkedAssetId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Write only. Copies an image stored on another of your assets into this
      # image field. The image is checked against this field's constraints and
      # not scanned again. Also requires `partnercentral:GetCampaignAsset` on
      # the source campaign. Reads return the copy as `ImageReference`.
      class CampaignAssetImage
        getter value : AWS::PartnerCentralMarketing::CampaignAssetImageSource

        def initialize(@value : AWS::PartnerCentralMarketing::CampaignAssetImageSource)
        end

        include Readers
        override_variant_reader(as_campaign_asset_image, AWS::PartnerCentralMarketing::CampaignAssetImageSource)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("CampaignAssetImage")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Text | Variants::ImageReference | Variants::LinkedAssetId | Variants::CampaignAssetImage | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {image_reference, ImageReference, ::String},
      {linked_asset_id, LinkedAssetId, ::String},
      {campaign_asset_image, CampaignAssetImage, AWS::PartnerCentralMarketing::CampaignAssetImageSource},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Text"               then Variants::Text.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "ImageReference"     then Variants::ImageReference.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "LinkedAssetId"      then Variants::LinkedAssetId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "CampaignAssetImage" then Variants::CampaignAssetImage.new(::AWS::Core::CBOR.read_value(decoder, AWS::PartnerCentralMarketing::CampaignAssetImageSource))
                 else                           (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TemplateFieldValue", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TemplateFieldValue", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A plain-text field's constraints and placeholder.
  class TextFieldType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Minimum accepted length.
    member min_length : ::Int32, "MinLength"

    # Maximum accepted length.
    member max_length : ::Int32, "MaxLength"

    # Regular expression the value must match — used for URL, email, phone
    # and hex-colour fields.
    member pattern : ::String, "Pattern"

    # Example text shown where the field is empty in a preview of the asset.
    # Never the asset's value: it is not set on the asset at create, does
    # not fill a required field, and is never published.
    member placeholder : ::String, "Placeholder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " min_length="
      @min_length.inspect(io)
      io << ", max_length="
      @max_length.inspect(io)
      io << ", pattern="
      @pattern.inspect(io)
      io << ", placeholder="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The marketing theme of a campaign template. Clients must tolerate values
  # added later.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::Theme, Theme,
    {Ai, "AI", "Artificial intelligence, including generative and agentic AI."},
    {MigrationModernization, "MIGRATION_MODERNIZATION", "Migration and modernization."},
    {Security, "SECURITY", "Security."},
    {DataAnalytics, "DATA_ANALYTICS", "Data and analytics."},
    {AwsTrainingCertification, "AWS_TRAINING_CERTIFICATION", "AWS Training and Certification."},
    {AwsMarketplace, "AWS_MARKETPLACE", "AWS Marketplace."},
    {Connect, "CONNECT", "Amazon Connect."},
    {Events, "EVENTS", "Events, such as webinars and solution days."},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # Seconds before retry.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Input for UntagResource.
  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag keys to remove. Associated values are removed with them.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # Output for UntagResource.
  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Input for UpdateCampaignAsset operation.
  class UpdateCampaignAssetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # **Required.**
    # The asset identifier.
    member campaign_asset_identifier : ::String, "CampaignAssetIdentifier", required: true

    # Value-only updates to the asset's pinned template fields, keyed by
    # FieldId. The field schema (labels, descriptions, constraints,
    # placeholders, image defaults) is service-owned and pinned at
    # instantiation, so clients send only the values they are changing.
    # Fields omitted keep their stored values; send the entry with `Value`
    # omitted to clear one.
    #
    # Named `FieldValues` to match the member it edits on `CampaignAsset`,
    # which is the same concept read back. It was `templateFieldUpdates`;
    # the two names for one concept were the defect, not the length.
    member field_values : ::Array(AWS::PartnerCentralMarketing::FieldValueInput), "FieldValues"

    # Selects a multi-layout asset's layout: one of the values in
    # `CampaignAsset.layout.options`.
    #
    # PATCH: omitted leaves the selection unchanged, and there is no way to
    # clear it. A value that is not one of the asset's options — or any
    # value on a single-layout asset — is a plain `ValidationException`,
    # and nothing in the call is applied. Every pinned field stays writable
    # whichever layout is selected.
    member layout : ::String, "Layout"

    # When a **sendable** asset (`EMAIL`, `SOCIAL_POST`) sends: on
    # activation, or at `ScheduledSendAt`.
    #
    # A mode beside a value rather than a union, on purpose: `ScheduledSendAt` stays a plain `Timestamp`, and
    # the precedent is EventBridge Scheduler's `FlexibleTimeWindow { Mode, MaximumWindowInMinutes }`. The pair
    # is checked as one, and a request where they disagree is refused with `ValidationException`
    # (`INVALID_VALUE`, naming the member) and applies nothing:
    # - `SCHEDULED` requires `ScheduledSendAt`; a reschedule resends
    #   `SCHEDULED` with the new time;
    # - `ON_ACTIVATION` forbids `ScheduledSendAt`, and drops any time
    #   already stored;
    # - `ScheduledSendAt` without `SendMode` is refused.
    #
    # PATCH: omitted leaves both unchanged. Until a mode is chosen the asset
    # reports `SEND_MODE_MISSING` and does not activate: no default, because
    # an unchosen send mails the real audience. Rejected with
    # `ValidationException` (`NOT_SUPPORTED_FOR_CATEGORY`) for a category
    # that has no send (`LANDING_PAGE`, `DOCUMENT`, `BANNER_AD`). Like every
    # other edit, it reaches the delivery platform at the asset's next
    # activation, and a live email or social post refuses it
    # (`ASSET_ALREADY_ACTIVE`): deactivate first.
    member send_mode : (AWS::PartnerCentralMarketing::SendMode | ::String), "SendMode", converter: AWS::PartnerCentralMarketing::Converters::SendMode

    # The send time, with `SendMode: SCHEDULED` and only then. See
    # `SendMode`.
    #
    # Must be at least an hour out (`SEND_WINDOW_TOO_SOON`), unless it is
    # the time already stored: resending the stored mode and time changes
    # nothing and is accepted, so a form that always resubmits does not trip
    # the window.
    #
    # Must also fall on or before the campaign's `EndOn` (by the end of that
    # UTC day): refused with `ValidationException` (`INVALID_VALUE`)
    # otherwise, so nothing is scheduled to send after the campaign
    # completes.
    #
    # Was `scheduleDate`, a `YYYY-MM-DD` string. Retyped because a date
    # alone cannot express a send *time*, which is the whole point of a
    # schedule — and because the resource already spelled the same concept
    # `ScheduledSendAt` on the activation responses. Two spellings of one
    # concept on one resource was the defect.
    member scheduled_send_at : ::Time, "ScheduledSendAt", converter: AWS::JSON::EpochSecondsConverter

    # Idempotency token. Retry-safety only — this is **not** a concurrency
    # token, and sequential edits to one field are last-writer-wins.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", campaign_identifier="
      @campaign_identifier.inspect(io)
      io << ", campaign_asset_identifier="
      @campaign_asset_identifier.inspect(io)
      io << ", field_values="
      io << "[REDACTED]"
      io << ", layout="
      @layout.inspect(io)
      io << ", send_mode="
      @send_mode.inspect(io)
      io << ", scheduled_send_at="
      @scheduled_send_at.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Output for UpdateCampaignAsset.
  #
  # A minimal acknowledgment, not an echo. Read GetCampaignAsset for the
  # applied values (`FieldValues`).
  class UpdateCampaignAssetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The asset identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The asset's state, **unchanged**.
    #
    # An update never moves it, so a live asset stays ACTIVE while its
    # edited values take effect for the next activation. There is no
    # edit-outcome member: a 200 means every submitted value applied, and
    # every failure is a refusal on the call itself (DG-040 Decision 11).
    member state : (AWS::PartnerCentralMarketing::CampaignAssetState | ::String), "State", converter: AWS::PartnerCentralMarketing::Converters::CampaignAssetState, required: true

    # **Required.**
    # What must be fixed on this asset before it can be activated. Empty
    # when the asset is ready.
    #
    # Issues don't block saving: an asset can be saved incomplete and fixed
    # over several updates. `StartCampaignAssetActivationTask` refuses an
    # asset that still has issues: an issue blocks activation when only an
    # edit to the asset can change the outcome. Most issues name the field
    # to fix in `FieldId`. Fix it with `UpdateCampaignAsset`, then read this
    # list again.
    #
    # Besides the issues computed from the asset's content, the list carries
    # what the last activation found: `CONTENT_REJECTED` and
    # `PARTNER_IMAGE_REJECTED` when moderation refused a field. Editing that
    # field removes its issue. A `CONTENT_REJECTED` without a `FieldId`
    # means the text was refused as a whole; editing any text field removes
    # it.
    #
    # Problems with the campaign's own settings, such as a missing recipient
    # list, and with the partner's profile, such as a missing logo, are
    # reported on `Campaign.ActivationIssues`, not here.
    member activation_issues : ::Array(AWS::PartnerCentralMarketing::ActivationIssue), "ActivationIssues", required: true

    define_shape_methods
  end

  # Input for UpdateCampaign operation.
  class UpdateCampaignRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog (AWS or Sandbox).
    member catalog : (AWS::PartnerCentralMarketing::Catalog | ::String), "Catalog", converter: AWS::PartnerCentralMarketing::Converters::Catalog, required: true

    # **Required.**
    # The campaign identifier.
    member campaign_identifier : ::String, "CampaignIdentifier", required: true

    # The display name.
    member name : ::String, "Name"

    # Sets or replaces the address the campaign's emails are sent from.
    # Checked by the same three rules as on `CreateCampaign`, with the same
    # codes, but only when it differs, ignoring case, from the stored
    # sender: re-sending the stored one is not checked, and
    # `StartCampaignAssetActivationTask` re-checks it before an email
    # activates.
    #
    # Replaces, never clears: like every member of this operation, an
    # omitted value leaves the sender as it was, and there is no way to
    # remove one once set.
    member sender_email : ::String, "SenderEmail"

    # Sets or replaces the URL of the partner's privacy policy. Replaces,
    # never clears.
    member privacy_policy_url : ::String, "PrivacyPolicyUrl"

    # Sets or replaces the partner's postal address. Replaces, never clears.
    member partner_address : ::String, "PartnerAddress"

    # Sets or replaces the partner's badge, checked exactly as on
    # `CreateCampaign`. Replaces, never clears: upload the Standalone AWS
    # Partner badge to show it again. The badge an asset already published
    # keeps showing on it until that asset is activated again.
    member partner_badge : AWS::PartnerCentralMarketing::FileRef, "PartnerBadge"

    # Replaces the campaign's attached recipient list.
    #
    # The referenced object is copied and pinned again on every call that
    # supplies it, so the pinned copy always reflects the *last*
    # `UpdateCampaign` that named one. Editing the source object in your own
    # bucket without calling this operation again has no effect.
    #
    # Replaces, never detaches: a partner can swap the list but cannot
    # remove it.
    member email_target : AWS::PartnerCentralMarketing::FileRef, "EmailTarget"

    # Engagement groups whose contacts the campaign's emails will also go to
    # (see `CreateCampaign`). Replaces the stored list; never clears it.
    #
    # As on `CreateCampaign`: each group once (`INVALID_VALUE` otherwise),
    # not checked against your groups when saved, and resolved at Start
    # where the stage can (`ENGAGEMENT_GROUPS_UNAVAILABLE` where it can't).
    member email_target_engagement_group_ids : ::Array(::String), "EmailTargetEngagementGroupIds"

    # Sets the account the campaign's social posts publish from, per
    # platform. Each platform named replaces that platform's choice; a
    # platform not named keeps its own. Replaces, never clears.
    #
    # Not checked against your connections here: a connection can be deleted
    # at any time, so the activation checks the choice. See
    # `Campaign$SocialConnections`.
    member social_connections : ::Hash((AWS::PartnerCentralMarketing::Platform | ::String), ::Array(::String)), "SocialConnections", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralMarketing::Platform, AWS::JSON::IdentityConverter(::Array(::String)))

    # What the partner expects the campaign to cost.
    member estimated_budget : AWS::PartnerCentralMarketing::MonetaryValue, "EstimatedBudget"

    # The campaign's total budget.
    member total_budget : AWS::PartnerCentralMarketing::MonetaryValue, "TotalBudget"

    # Target audience configuration.
    member target_audience : AWS::PartnerCentralMarketing::TargetAudience, "TargetAudience"

    # Idempotency token. Accepted and not stored: this is a change-only
    # partial update with last-writer-wins, so re-applying the same call
    # produces the same result and the same response. There is nothing a
    # replay cache would protect.
    member client_token : ::String, "ClientToken"

    # The first day of the campaign's run window. Not after `EndOn`
    # (`ValidationException`, `INVALID_VALUE`).
    member start_on : ::String, "StartOn"

    # The last day of the campaign's run window, inclusive and in UTC.
    #
    # Editable only while the campaign is open, like everything else here:
    # once the stored `EndOn` has passed the campaign is completed and this
    # update is refused (`CAMPAIGN_COMPLETED`). Refused with
    # `ValidationException` (`INVALID_VALUE`) when it is in the past, or
    # earlier than the day of a scheduled send on one of the campaign's
    # assets: move or cancel that send first. Setting it to today ends the
    # campaign at the next UTC midnight.
    member end_on : ::String, "EndOn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", campaign_identifier="
      @campaign_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sender_email="
      io << "[REDACTED]"
      io << ", privacy_policy_url="
      @privacy_policy_url.inspect(io)
      io << ", partner_address="
      io << "[REDACTED]"
      io << ", partner_badge="
      @partner_badge.inspect(io)
      io << ", email_target="
      @email_target.inspect(io)
      io << ", email_target_engagement_group_ids="
      @email_target_engagement_group_ids.inspect(io)
      io << ", social_connections="
      @social_connections.inspect(io)
      io << ", estimated_budget="
      @estimated_budget.inspect(io)
      io << ", total_budget="
      @total_budget.inspect(io)
      io << ", target_audience="
      @target_audience.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", start_on="
      @start_on.inspect(io)
      io << ", end_on="
      @end_on.inspect(io)
      io << ">"
    end
  end

  # Output for UpdateCampaign.
  class UpdateCampaignResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The campaign identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error message.
    member message : ::String, "Message"

    # The single coarse reason the request was rejected, for a caller that
    # does not care which field.
    member reason : (AWS::PartnerCentralMarketing::ValidationExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralMarketing::Converters::ValidationExceptionReason

    # Every field that failed, not just the first.
    #
    # ⚠️ **Every field, deliberately.** The convention comment carried
    # by most internal models — *"if more than one field caused the error,
    # pick one and elaborate in the message"* — is the reading this
    # service does NOT take: a partner editing a form would then discover
    # their errors one request at a time. The whole request is validated and
    # the full set reported, so one round of fixes is one call.
    #
    # **Each entry names a member of the request just sent**, and only that:
    # the value to change and send again. A template field value is `Name`
    # `FieldValues` with the template field in `FieldId`, one entry per
    # failing field.
    #
    # **When it is present.** Only when the refusal points at something the partner fixes in a
    # form, and then every such refusal carries it:
    # - `UpdateCampaignAsset`: `FieldValues` (including a file the content
    #   scan declined, which is why a partner
    #   handles image failures and text failures the same way, through this list), `Layout`, `SendMode` and
    #   `ScheduledSendAt`;
    # - `CreateCampaign` and `UpdateCampaign`: campaign settings and files;
    # - `GetCampaignTemplate`: `Identifier`.
    #
    # Every other `ValidationException` carries `Message` only — tags,
    # ARNs, social connections, exports, and `CAMPAIGN_INCOMPLETE`, whose
    # missing settings are not members of the request it refuses.
    member field_list : ::Array(AWS::PartnerCentralMarketing::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  #
  # A caller branches on `Reason`, and where the rejection is attributable
  # to particular fields it reads `FieldList` rather than parsing `Message`,
  # which is prose and may change.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # A field that failed validation.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The member of the request that failed, as the request names it:
    # `FieldValues` for a template field value, `Layout`, `EmailTarget`,
    # `Identifier`, and so on. It is never a template field id: a template
    # field is always `FieldValues`, with the field in `FieldId`.
    member name : ::String, "Name", required: true

    # **Required.**
    # Why this field failed, in prose a partner can be shown directly.
    member message : ::String, "Message", required: true

    # The template field that failed, when `Name` is `FieldValues`; absent
    # otherwise.
    member field_id : ::String, "FieldId"

    # Why this field failed, as a value a client branches on. Read this
    # rather than `Message`.
    member code : (AWS::PartnerCentralMarketing::ValidationExceptionFieldCode | ::String), "Code", converter: AWS::PartnerCentralMarketing::Converters::ValidationExceptionFieldCode

    define_shape_methods
  end

  # Why one field was refused.
  #
  # A modeled enum rather than a free string because a client branches on it
  # — a partner UI highlights the field and picks its own wording, which
  # it cannot do from prose. `partnercentralbenefits` models its
  # `ValidationExceptionField$Code` the same way.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::ValidationExceptionFieldCode, ValidationExceptionFieldCode,
    {ValueTooShort, "VALUE_TOO_SHORT", "The value is shorter than the field's `MinLength`."},
    {ValueTooLong, "VALUE_TOO_LONG", "The value is longer than the field's `MaxLength`."},
    {PatternMismatch, "PATTERN_MISMATCH", "The value does not match the field's `Pattern`."},
    {DisallowedHtmlTag, "DISALLOWED_HTML_TAG", "A rich-text value carries a tag outside the field's `AllowedTags`."},
    {WrongValueType, "WRONG_VALUE_TYPE", "The value's kind does not match the field's kind — text supplied for an\nimage field, or an `ImageReference` or `CampaignAssetImage` supplied for a\ntext field."},
    {FileReferenceInvalid, "FILE_REFERENCE_INVALID", "A staged-file reference — an image field's value, `EmailTarget`, or any\nother member taking a staged upload — is not usable: not an `s3://` URI,\nmalformed, missing its `VersionId`, naming a bucket that is not the\nPartner Central file staging bucket, or naming no file at that key and\nversion. For an image field, also a URL that is not a suggested image\nBuild with AI returned, including a URL a read returned."},
    {FileReferenceNotOwned, "FILE_REFERENCE_NOT_OWNED", "The staged path is under a different AWS account id than the caller's. Its\nown code rather than `FILE_REFERENCE_INVALID` because the fix differs: the\nreference is well formed, it just is not yours."},
    {ImageFormatNotSupported, "IMAGE_FORMAT_NOT_SUPPORTED", "The file's extension is not an image format this service accepts."},
    {ImageFormatNotAllowed, "IMAGE_FORMAT_NOT_ALLOWED", "The file is an image, but not one this field's `AllowedFormats` permits."},
    {ImageTooLarge, "IMAGE_TOO_LARGE", "The file is larger than this field's `MaxSizeBytes`."},
    {FileTooLarge, "FILE_TOO_LARGE", "A non-image file is larger than the service accepts — today only a\ncampaign's recipient list."},
    {ScanRejected, "SCAN_REJECTED", "The content scan declined the file. The field keeps the value it already\nhad; supply a different file."},
    {UnknownField, "UNKNOWN_FIELD", "No field of this name exists in the asset's pinned schema. Also returned\nfor a field the service fills itself, such as an email's fixed link to its\nlanding page: such a field is never listed."},
    {ImageAspectRatioMismatch, "IMAGE_ASPECT_RATIO_MISMATCH", "The image's shape is too far from the slot's recommended size to fill it.\nA document image slot that declares `RecommendedWidthPixels` and\n`RecommendedHeightPixels` is filled and clipped, so a much taller or wider\nimage would lose most of its content. Supply an image close to the size\nthe message names."},
    {FieldSetOnCampaign, "FIELD_SET_ON_CAMPAIGN", "The field shows a campaign setting, named by the field's\n`CampaignSetting`, so its value comes from the campaign and an asset\ncannot override it. Change it with `UpdateCampaign` instead."},
    {EmailColumnMissing, "EMAIL_COLUMN_MISSING", "A campaign's recipient list has no header row naming the email column.\nName it `Email`, `E-mail`, `Email Address` or `E-mail Address`; case,\nspaces and punctuation do not matter."},
    {RecipientListTooLarge, "RECIPIENT_LIST_TOO_LARGE", "A campaign's recipient list carries more than 10,000 distinct addresses."},
    {RecipientListEmpty, "RECIPIENT_LIST_EMPTY", "A campaign's recipient list holds no valid email address — an empty\nfile, a header with no rows, or rows that all fail the address format\ncheck."},
    {InvalidValue, "INVALID_VALUE", "The value is not one this member accepts: a `Layout` naming none of the\nasset's layout options, an `AssetLink` value naming no asset of the\nfield's category on this campaign, or a `SendMode` and `ScheduledSendAt`\nthat disagree (the entry names the member to change)."},
    {NotSupportedForCategory, "NOT_SUPPORTED_FOR_CATEGORY", "The member does not apply to this asset's category — today `SendMode` or\n`ScheduledSendAt` on an asset that has no send."},
    {RecipientListNotUtf8, "RECIPIENT_LIST_NOT_UTF8", "A campaign's recipient list is not UTF-8 text — a UTF-16 file, for\ninstance. Save it as UTF-8 CSV."},
    {FieldFromPartnerProfile, "FIELD_FROM_PARTNER_PROFILE", "The field shows a value of the partner's AWS Partner Central profile,\nnamed by the field's `PartnerProfileField`, so an asset cannot override\nit. Change it in Partner Central instead."},
    {CopySourceInvalid, "COPY_SOURCE_INVALID", "The image a `CampaignAssetImage` names cannot be copied: no image field\nholding an image was found at that source among your assets. The message\nsays which part did not resolve."},
    {SenderDomainNotAllianceLead, "SENDER_DOMAIN_NOT_ALLIANCE_LEAD", "A campaign's `SenderEmail` is not on the domain of the partner's alliance\nlead email in AWS Partner Central. The domain must match exactly, ignoring\ncase; a subdomain does not."},
    {SenderDomainDkimMissing, "SENDER_DOMAIN_DKIM_MISSING", "The sender's domain has no CNAME record `dkim._domainkey.` + the domain\n→ `dkim._domainkey.md02.com` (or `dkim.md02.com`), or its DNS could not\nbe checked. Without it the delivery platform rewrites the From address. A\nshared mail provider's domain can't carry it. May appear with\n`SENDER_DOMAIN_DMARC_MISSING`, as two entries naming `SenderEmail`."},
    {SenderDomainDmarcMissing, "SENDER_DOMAIN_DMARC_MISSING", "The sender's domain has no DMARC record, a single TXT record at `_dmarc.`\n+ the domain starting `v=DMARC1` with a `p` tag of `none`, `quarantine` or\n`reject` (the minimum is `v=DMARC1; p=none;`), or its DNS could not be\nchecked. Without it the delivery platform rewrites the From address. A\nshared mail provider's domain can't carry it. May appear with\n`SENDER_DOMAIN_DKIM_MISSING`, as two entries naming `SenderEmail`."},
    {PartnerBadgeNotEligible, "PARTNER_BADGE_NOT_ELIGIBLE", "A badge needs the partner's primary AWS Partner path to be at stage\nValidated or Differentiated. Below that, a campaign shows no badge at all,\nso `PartnerBadge` is refused and nothing is uploaded."},
  )

  # Why the request failed validation, coarsely.
  #
  # Matches the shape `partnercentralbenefits` ships
  # (`ValidationException$Reason`) so a client that already reads one
  # Partner Central API's validation errors reads this one the same way.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralMarketing::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", "One or more fields failed their own constraints; `FieldList` names them."},
    {CannotParse, "CANNOT_PARSE", "The request could not be interpreted at all, so no field can be named."},
    {Other, "OTHER", "The request is invalid for a reason that is not attributable to a single\nfield."},
    {CampaignIncomplete, "CAMPAIGN_INCOMPLETE", "The campaign lacks a setting an asset in the request needs, so nothing was\nstarted. Carries no `FieldList`: what is missing is a campaign setting,\nset with `UpdateCampaign`, not a member of this request. Assets that need\nno missing setting are not affected: a request naming only those proceeds.\n`GetCampaign`'s `ActivationIssues` names each missing setting and the\nassets it blocks."},
  )
end
