require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralAccount
  class AcceptConnectionInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation to accept.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AcceptConnectionInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the accepted connection between the two partners.
    member connection : AWS::PartnerCentralAccount::Connection, "Connection", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The specific reason for the access denial.
    member reason : (AWS::PartnerCentralAccount::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # The request was denied due to insufficient permissions. The caller does
  # not have the required permissions to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {AccessDenied, "ACCESS_DENIED", ""},
    {IncompatibleBenefitAwsPartnerState, "INCOMPATIBLE_BENEFIT_AWS_PARTNER_STATE", ""},
    {IncompatiblePartnerState, "INCOMPATIBLE_PARTNER_STATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::AccessType, AccessType,
    {AllowAll, "ALLOW_ALL", ""},
    {DenyAll, "DENY_ALL", ""},
    {AllowByDefaultDenySome, "ALLOW_BY_DEFAULT_DENY_SOME", ""},
  )

  # Summary information about an AWS account.
  class AccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name associated with the AWS account.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Contains contact information for the primary alliance lead responsible
  # for partnership activities.
  class AllianceLeadContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first name of the alliance lead contact person.
    member first_name : ::String, "FirstName", required: true

    # **Required.**
    # The last name of the alliance lead contact person.
    member last_name : ::String, "LastName", required: true

    # **Required.**
    # The email address of the alliance lead contact person.
    member email : ::String, "Email", required: true

    # **Required.**
    # The business title or role of the alliance lead contact person.
    member business_title : ::String, "BusinessTitle", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", email="
      @email.inspect(io)
      io << ", business_title="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateAwsTrainingCertificationEmailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The email address used to verify domain ownership for AWS training and
    # certification association.
    member email : ::String, "Email", required: true

    # **Required.**
    # The verification code sent to the email address to confirm domain
    # ownership.
    member email_verification_code : ::String, "EmailVerificationCode", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", email="
      @email.inspect(io)
      io << ", email_verification_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateAwsTrainingCertificationEmailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the business plan item to link.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the opportunity or campaign to link
    # to the item. Its catalog must match `Catalog`.
    member association_resource_identifier : ::String, "AssociationResourceIdentifier", required: true

    define_shape_methods
  end

  class AssociateBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about an association between a business plan item
  # and an opportunity or a campaign.
  class AssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the business plan that contains the item.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The ID of the business plan item that the association links.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated opportunity or
    # campaign.
    member association_resource_arn : ::String, "AssociationResourceArn", required: true

    # **Required.**
    # The date and time of the first association between the item and the
    # resource, in ISO 8601 format (UTC). Associating them again doesn't
    # change this value.
    member associated_at : ::Time, "AssociatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information about an attachment in a business plan.
  class AttachmentDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The file name of the attachment, which identifies it in the plan.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # Indicates who added the attachment: you (`PARTNER`) or AWS (`AWS`).
    member source : (AWS::PartnerCentralAccount::AttachmentSource | ::String), "Source", converter: AWS::PartnerCentralAccount::Converters::AttachmentSource, required: true

    # **Required.**
    # The date and time when the attachment was added or last replaced, in
    # ISO 8601 format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ID of the business plan item that the attachment relates to. The
    # response doesn't include this field if the attachment relates to the
    # whole plan.
    member plan_item_id : ::String, "PlanItemId"

    # The size of the file, in bytes.
    member size_bytes : ::Int64, "SizeBytes"

    # The media type of the file, detected when the file was scanned.
    member content_type : ::String, "ContentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::AttachmentSource, AttachmentSource,
    {Aws, "AWS", ""},
    {Partner, "PARTNER", ""},
  )

  # Contains summary information about an attachment in a business plan.
  # When you list attachments, each summary includes the ID, ARN, and
  # catalog of the business plan. When you delete an attachment, the summary
  # omits them.
  class AttachmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The file name of the attachment, which identifies it in the plan.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # Indicates who added the attachment: you (`PARTNER`) or AWS (`AWS`).
    member source : (AWS::PartnerCentralAccount::AttachmentSource | ::String), "Source", converter: AWS::PartnerCentralAccount::Converters::AttachmentSource, required: true

    # **Required.**
    # The date and time when the attachment was added or last replaced, in
    # ISO 8601 format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ID of the business plan that contains the attachment.
    member plan_id : ::String, "PlanId"

    # The Amazon Resource Name (ARN) of the business plan that contains the
    # attachment.
    member plan_arn : ::String, "PlanArn"

    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog"

    # The ID of the business plan item that the attachment relates to. The
    # response doesn't include this field if the attachment relates to the
    # whole plan.
    member plan_item_id : ::String, "PlanItemId"

    # The size of the file, in bytes.
    member size_bytes : ::Int64, "SizeBytes"

    # The media type of the file, detected when the file was scanned.
    member content_type : ::String, "ContentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::AwsEngagement, AwsEngagement,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about an attachment import task.
  class BusinessPlanAttachmentImportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan to attach the file to. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the attachment import task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the attachment import task. An import task has one of
    # the following statuses:
    #
    # - `IN_PROGRESS` - The file isn't attached yet.
    # - `SUCCEEDED` - The file passed the malware and file type checks and
    #   is attached.
    # - `FAILED` - AWS Partner Central rejected the file, couldn't read it,
    #   or couldn't finish checking it in time. `ErrorDetailList` gives each
    #   reason. To try again, start a new attachment import task.
    # - `CANCELED` - Attachment import tasks don't use this status.
    member status : (AWS::PartnerCentralAccount::BusinessPlanAttachmentImportTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanAttachmentImportTaskStatus, required: true

    # **Required.**
    # The file name of the attachment, taken from the last segment of the
    # `FileUrl` path.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # The date and time when the task started, in ISO 8601 format (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ID of the business plan item that the attachment relates to. The
    # response includes this field only if you provided one when you started
    # the task.
    member plan_item_id : ::String, "PlanItemId"

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reasons that the task failed. The response includes this field
    # only when `Status` is `FAILED`.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanAttachmentImportTaskStatus, BusinessPlanAttachmentImportTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Contains information about why a task failed.
  class BusinessPlanErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason code for the failure.
    member reason : (AWS::PartnerCentralAccount::BusinessValidationCode | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::BusinessValidationCode, required: true

    # **Required.**
    # A description of the failure.
    member message : ::String, "Message", required: true

    # The name of the request field that caused the failure, such as
    # `FileUrl`. The response doesn't include this field if the failure
    # isn't about one field.
    member name : ::String, "Name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanHistoryAction, BusinessPlanHistoryAction,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  # Contains information about a change to one attribute, recorded in the
  # change history of a business plan.
  class BusinessPlanHistoryAttributeChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute that changed. Fields in an item's `Detail`
    # start with `Detail.`, for example `Detail.Priority`.
    member attribute_name : ::String, "AttributeName", required: true

    # The value before the change. The response doesn't include this field
    # if the entry records a creation, or if the attribute had no value.
    member old_value : ::AWS::Document, "OldValue"

    # The value after the change. The response doesn't include this field if
    # the change removed the value.
    member new_value : ::AWS::Document, "NewValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      @attribute_name.inspect(io)
      io << ", old_value="
      io << "[REDACTED]"
      io << ", new_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanHistoryChangeActor, BusinessPlanHistoryChangeActor,
    {Partner, "PARTNER", ""},
    {Aws, "AWS", ""},
  )

  # Contains information about one change to a business plan or to one of
  # its items. The entry lists the attributes that the change modified.
  class BusinessPlanHistoryEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the history entry.
    member id : ::String, "Id", required: true

    # **Required.**
    # Indicates whether the entry records a change to the plan (`PLAN`) or
    # to one of its items (`ITEM`).
    member scope : (AWS::PartnerCentralAccount::BusinessPlanHistoryScope | ::String), "Scope", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanHistoryScope, required: true

    # **Required.**
    # The kind of change: `CREATE`, `UPDATE`, or `DELETE`.
    member action : (AWS::PartnerCentralAccount::BusinessPlanHistoryAction | ::String), "Action", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanHistoryAction, required: true

    # **Required.**
    # The ID of the business plan.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Indicates who made the change: you (`PARTNER`) or AWS (`AWS`).
    member changed_by : (AWS::PartnerCentralAccount::BusinessPlanHistoryChangeActor | ::String), "ChangedBy", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanHistoryChangeActor, required: true

    # **Required.**
    # The date and time when the change was made, in ISO 8601 format (UTC).
    member changed_at : ::Time, "ChangedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The attributes that the change modified. An `UPDATE` entry lists only
    # the attributes whose values changed.
    member changes : ::Array(AWS::PartnerCentralAccount::BusinessPlanHistoryAttributeChange), "Changes", required: true

    # The ID of the item that changed. The response includes this field only
    # when `Scope` is `ITEM`.
    member plan_item_id : ::String, "PlanItemId"

    # The type of the item that changed. The response includes this field
    # only when `Scope` is `ITEM`.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", plan_id="
      @plan_id.inspect(io)
      io << ", plan_arn="
      @plan_arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", changed_by="
      @changed_by.inspect(io)
      io << ", changed_at="
      @changed_at.inspect(io)
      io << ", changes="
      io << "[REDACTED]"
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanHistoryScope, BusinessPlanHistoryScope,
    {Plan, "PLAN", ""},
    {Item, "ITEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanItemStage, BusinessPlanItemStage,
    {Build, "BUILD", ""},
    {Market, "MARKET", ""},
    {Sell, "SELL", ""},
    {Onboard, "ONBOARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanItemStatus, BusinessPlanItemStatus,
    {NotStarted, "NOT_STARTED", ""},
    {OnTrack, "ON_TRACK", ""},
    {AtRisk, "AT_RISK", ""},
    {Dropped, "DROPPED", ""},
    {Completed, "COMPLETED", ""},
    {Missed, "MISSED", ""},
    {NotComplete, "NOT_COMPLETE", ""},
  )

  # Contains summary information about a business plan item.
  class BusinessPlanItemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the item.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The ID of the business plan that contains the item.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan that contains the
    # item.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The type of the item. An item has one of the following types:
    #
    # - `GOAL` - A revenue objective for the plan year, with a target.
    # - `KPI` - A key performance indicator (KPI) that measures one of the
    #   predefined business plan metrics.
    # - `INITIATIVE` - A program that you run during the plan year.
    # - `ACTIVITY` - A task in an initiative.
    # - `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #   AWS migrated to AWS Partner Central. You can't create items of this
    #   type.
    # - `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #   migrated to AWS Partner Central. You can't create items of this
    #   type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType, required: true

    # **Required.**
    # The progress status of the item. An item has one of the following
    # statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    #
    # You set `Status`. For goals and key performance indicators (KPIs), AWS
    # Partner Central also reports whether the item met its target in
    # `CompletionStatus`.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus, required: true

    # **Required.**
    # The date and time when the item was last updated, in ISO 8601 format
    # (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    member name : ::String, "Name"

    # The name of the item, taken from its `Detail`: the metric name of a
    # goal or key performance indicator (KPI), or the name of an initiative
    # or activity. The response doesn't include this field if the `Detail`
    # doesn't include one.
    member display_name : ::String, "DisplayName"

    # The person in your organization who owns the item. The response
    # doesn't include this field if the item has no owner.
    member owner : ::String, "Owner"

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The location of the item. The response doesn't include this field if
    # the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # For an activity, the ID of the initiative that contains it. The
    # response doesn't include this field for other item types.
    member parent_item_id : ::String, "ParentItemId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_item_id="
      @plan_item_id.inspect(io)
      io << ", plan_id="
      @plan_id.inspect(io)
      io << ", plan_arn="
      @plan_arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", stage="
      @stage.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanItemType, BusinessPlanItemType,
    {Goal, "GOAL", ""},
    {Kpi, "KPI", ""},
    {Initiative, "INITIATIVE", ""},
    {Activity, "ACTIVITY", ""},
    {PartnershipGoal, "PARTNERSHIP_GOAL", ""},
    {StrategicGoal, "STRATEGIC_GOAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanLocation, BusinessPlanLocation,
    {Global, "GLOBAL", ""},
    {AsiaPacificAndJapan, "ASIA_PACIFIC_AND_JAPAN", ""},
    {EuropeMiddleEastAndAfrica, "EUROPE_MIDDLE_EAST_AND_AFRICA", ""},
    {GreaterChina, "GREATER_CHINA", ""},
    {LatinAmerica, "LATIN_AMERICA", ""},
    {NorthAmerica, "NORTH_AMERICA", ""},
    {AustraliaAndNewZealand, "AUSTRALIA_AND_NEW_ZEALAND", ""},
    {BrazilSubRegion, "BRAZIL_SUB_REGION", ""},
    {CanadaSubRegion, "CANADA_SUB_REGION", ""},
    {ChinaMainlandAndHongKong, "CHINA_MAINLAND_AND_HONG_KONG", ""},
    {EuropeCentral, "EUROPE_CENTRAL", ""},
    {EuropeNorth, "EUROPE_NORTH", ""},
    {EuropeSouth, "EUROPE_SOUTH", ""},
    {FranceSubRegion, "FRANCE_SUB_REGION", ""},
    {GermanySubRegion, "GERMANY_SUB_REGION", ""},
    {IndiaSubRegion, "INDIA_SUB_REGION", ""},
    {IsraelSubRegion, "ISRAEL_SUB_REGION", ""},
    {JapanSubRegion, "JAPAN_SUB_REGION", ""},
    {KoreaSubRegion, "KOREA_SUB_REGION", ""},
    {MexicoSubRegion, "MEXICO_SUB_REGION", ""},
    {MiddleEastNorthAfricaAndTurkey, "MIDDLE_EAST_NORTH_AFRICA_AND_TURKEY", ""},
    {NorthernLatinAmerica, "NORTHERN_LATIN_AMERICA", ""},
    {SoutheastAsia, "SOUTHEAST_ASIA", ""},
    {SouthernLatinAmerica, "SOUTHERN_LATIN_AMERICA", ""},
    {SubSaharanAfrica, "SUB_SAHARAN_AFRICA", ""},
    {TaiwanSubRegion, "TAIWAN_SUB_REGION", ""},
    {UnitedKingdomAndIreland, "UNITED_KINGDOM_AND_IRELAND", ""},
    {UnitedStatesSubRegion, "UNITED_STATES_SUB_REGION", ""},
    {Ad, "AD", ""},
    {Ae, "AE", ""},
    {Af, "AF", ""},
    {Ag, "AG", ""},
    {Ai, "AI", ""},
    {Al, "AL", ""},
    {Am, "AM", ""},
    {Ao, "AO", ""},
    {Aq, "AQ", ""},
    {Ar, "AR", ""},
    {As, "AS", ""},
    {At, "AT", ""},
    {Au, "AU", ""},
    {Aw, "AW", ""},
    {Ax, "AX", ""},
    {Az, "AZ", ""},
    {Ba, "BA", ""},
    {Bb, "BB", ""},
    {Bd, "BD", ""},
    {Be, "BE", ""},
    {Bf, "BF", ""},
    {Bg, "BG", ""},
    {Bh, "BH", ""},
    {Bi, "BI", ""},
    {Bj, "BJ", ""},
    {Bl, "BL", ""},
    {Bm, "BM", ""},
    {Bn, "BN", ""},
    {Bo, "BO", ""},
    {Bq, "BQ", ""},
    {Br, "BR", ""},
    {Bs, "BS", ""},
    {Bt, "BT", ""},
    {Bv, "BV", ""},
    {Bw, "BW", ""},
    {By, "BY", ""},
    {Bz, "BZ", ""},
    {Ca, "CA", ""},
    {Cd, "CD", ""},
    {Cf, "CF", ""},
    {Cg, "CG", ""},
    {Ch, "CH", ""},
    {Ci, "CI", ""},
    {Cl, "CL", ""},
    {Cm, "CM", ""},
    {Cn, "CN", ""},
    {Co, "CO", ""},
    {Cr, "CR", ""},
    {Cu, "CU", ""},
    {Cv, "CV", ""},
    {Cw, "CW", ""},
    {Cy, "CY", ""},
    {Cz, "CZ", ""},
    {De, "DE", ""},
    {Dj, "DJ", ""},
    {Dk, "DK", ""},
    {Dm, "DM", ""},
    {Do, "DO", ""},
    {Dz, "DZ", ""},
    {Ec, "EC", ""},
    {Ee, "EE", ""},
    {Eg, "EG", ""},
    {Eh, "EH", ""},
    {Er, "ER", ""},
    {Es, "ES", ""},
    {Et, "ET", ""},
    {Fi, "FI", ""},
    {Fj, "FJ", ""},
    {Fk, "FK", ""},
    {Fm, "FM", ""},
    {Fo, "FO", ""},
    {Fr, "FR", ""},
    {Ga, "GA", ""},
    {Gb, "GB", ""},
    {Gd, "GD", ""},
    {Ge, "GE", ""},
    {Gf, "GF", ""},
    {Gg, "GG", ""},
    {Gh, "GH", ""},
    {Gi, "GI", ""},
    {Gl, "GL", ""},
    {Gm, "GM", ""},
    {Gn, "GN", ""},
    {Gp, "GP", ""},
    {Gq, "GQ", ""},
    {Gr, "GR", ""},
    {Gs, "GS", ""},
    {Gt, "GT", ""},
    {Gu, "GU", ""},
    {Gw, "GW", ""},
    {Gy, "GY", ""},
    {Hk, "HK", ""},
    {Hn, "HN", ""},
    {Hr, "HR", ""},
    {Ht, "HT", ""},
    {Hu, "HU", ""},
    {Id, "ID", ""},
    {Ie, "IE", ""},
    {Il, "IL", ""},
    {Im, "IM", ""},
    {In, "IN", ""},
    {Io, "IO", ""},
    {Iq, "IQ", ""},
    {Ir, "IR", ""},
    {Is, "IS", ""},
    {It, "IT", ""},
    {Je, "JE", ""},
    {Jm, "JM", ""},
    {Jo, "JO", ""},
    {Jp, "JP", ""},
    {Ke, "KE", ""},
    {Kg, "KG", ""},
    {Kh, "KH", ""},
    {Ki, "KI", ""},
    {Km, "KM", ""},
    {Kn, "KN", ""},
    {Kr, "KR", ""},
    {Kw, "KW", ""},
    {Ky, "KY", ""},
    {Kz, "KZ", ""},
    {La, "LA", ""},
    {Lb, "LB", ""},
    {Lc, "LC", ""},
    {Li, "LI", ""},
    {Lk, "LK", ""},
    {Lr, "LR", ""},
    {Ls, "LS", ""},
    {Lt, "LT", ""},
    {Lu, "LU", ""},
    {Lv, "LV", ""},
    {Ly, "LY", ""},
    {Ma, "MA", ""},
    {Mc, "MC", ""},
    {Md, "MD", ""},
    {Me, "ME", ""},
    {Mf, "MF", ""},
    {Mg, "MG", ""},
    {Mh, "MH", ""},
    {Mk, "MK", ""},
    {Ml, "ML", ""},
    {Mm, "MM", ""},
    {Mn, "MN", ""},
    {Mo, "MO", ""},
    {Mp, "MP", ""},
    {Mq, "MQ", ""},
    {Mr, "MR", ""},
    {Ms, "MS", ""},
    {Mt, "MT", ""},
    {Mu, "MU", ""},
    {Mv, "MV", ""},
    {Mw, "MW", ""},
    {Mx, "MX", ""},
    {My, "MY", ""},
    {Mz, "MZ", ""},
    {Na, "NA", ""},
    {Nc, "NC", ""},
    {Ne, "NE", ""},
    {Nf, "NF", ""},
    {Ng, "NG", ""},
    {Ni, "NI", ""},
    {Nl, "NL", ""},
    {No, "NO", ""},
    {Np, "NP", ""},
    {Nr, "NR", ""},
    {Nu, "NU", ""},
    {Nz, "NZ", ""},
    {Om, "OM", ""},
    {Pa, "PA", ""},
    {Pe, "PE", ""},
    {Pf, "PF", ""},
    {Pg, "PG", ""},
    {Ph, "PH", ""},
    {Pk, "PK", ""},
    {Pl, "PL", ""},
    {Pm, "PM", ""},
    {Pn, "PN", ""},
    {Pr, "PR", ""},
    {Ps, "PS", ""},
    {Pt, "PT", ""},
    {Pw, "PW", ""},
    {Py, "PY", ""},
    {Qa, "QA", ""},
    {Re, "RE", ""},
    {Ro, "RO", ""},
    {Rs, "RS", ""},
    {Ru, "RU", ""},
    {Rw, "RW", ""},
    {Sa, "SA", ""},
    {Sb, "SB", ""},
    {Sc, "SC", ""},
    {Sd, "SD", ""},
    {Se, "SE", ""},
    {Sg, "SG", ""},
    {Sh, "SH", ""},
    {Si, "SI", ""},
    {Sk, "SK", ""},
    {Sl, "SL", ""},
    {Sm, "SM", ""},
    {Sn, "SN", ""},
    {So, "SO", ""},
    {Sr, "SR", ""},
    {Ss, "SS", ""},
    {St, "ST", ""},
    {Sv, "SV", ""},
    {Sx, "SX", ""},
    {Sy, "SY", ""},
    {Sz, "SZ", ""},
    {Tc, "TC", ""},
    {Td, "TD", ""},
    {Tf, "TF", ""},
    {Tg, "TG", ""},
    {Th, "TH", ""},
    {Tj, "TJ", ""},
    {Tk, "TK", ""},
    {Tl, "TL", ""},
    {Tm, "TM", ""},
    {Tn, "TN", ""},
    {To, "TO", ""},
    {Tr, "TR", ""},
    {Tt, "TT", ""},
    {Tv, "TV", ""},
    {Tw, "TW", ""},
    {Tz, "TZ", ""},
    {Ua, "UA", ""},
    {Ug, "UG", ""},
    {Um, "UM", ""},
    {Us, "US", ""},
    {Uy, "UY", ""},
    {Uz, "UZ", ""},
    {Va, "VA", ""},
    {Vc, "VC", ""},
    {Ve, "VE", ""},
    {Vg, "VG", ""},
    {Vi, "VI", ""},
    {Vn, "VN", ""},
    {Vu, "VU", ""},
    {Wf, "WF", ""},
    {Xk, "XK", ""},
    {Ye, "YE", ""},
    {Yt, "YT", ""},
    {Za, "ZA", ""},
    {Zm, "ZM", ""},
    {Zw, "ZW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanStatus, BusinessPlanStatus,
    {Draft, "DRAFT", ""},
    {Active, "ACTIVE", ""},
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
    {InReview, "IN_REVIEW", ""},
  )

  # Contains information about a submission task.
  class BusinessPlanSubmissionTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that the task submitted. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the submission task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the submission task, which is separate from the plan's
    # status. A submission task has one of the following statuses:
    #
    # - `IN_PROGRESS` - AWS is reviewing the plan.
    # - `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    # - `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #   process the submission. The plan is back in `DRAFT` status.
    # - `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #   `CancelBusinessPlan` canceled the submission.
    member status : (AWS::PartnerCentralAccount::BusinessPlanSubmissionTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanSubmissionTaskStatus, required: true

    # **Required.**
    # The date and time when the plan was submitted, in ISO 8601 format
    # (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the task failed. The response includes this field only
    # when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`, AWS asked
    # for changes: update the plan and submit it again. If the reason is
    # `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't process the
    # submission: submit the plan again.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessPlanSubmissionTaskStatus, BusinessPlanSubmissionTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Contains summary information about a business plan.
  class BusinessPlanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The name of the business plan.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of the business plan.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus, required: true

    # **Required.**
    # The location that the business plan covers.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # **Required.**
    # The date and time when the business plan was created, in ISO 8601
    # format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the business plan was last updated, in ISO 8601
    # format (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The end date of the business plan. Its UTC calendar year is the plan
    # year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::BusinessValidationCode, BusinessValidationCode,
    {IncompatibleConnectionInvitationRequest, "INCOMPATIBLE_CONNECTION_INVITATION_REQUEST", ""},
    {IncompatibleLegalName, "INCOMPATIBLE_LEGAL_NAME", ""},
    {IncompatibleKnowYourBusinessStatus, "INCOMPATIBLE_KNOW_YOUR_BUSINESS_STATUS", ""},
    {IncompatibleIdentityVerificationStatus, "INCOMPATIBLE_IDENTITY_VERIFICATION_STATUS", ""},
    {InvalidAccountLinkingStatus, "INVALID_ACCOUNT_LINKING_STATUS", ""},
    {InvalidAccountState, "INVALID_ACCOUNT_STATE", ""},
    {IncompatibleDomain, "INCOMPATIBLE_DOMAIN", ""},
    {IneligibleAccountTier, "INELIGIBLE_ACCOUNT_TIER", ""},
    {MissingActiveSubsidiaryConnection, "MISSING_ACTIVE_SUBSIDIARY_CONNECTION", ""},
    {IncompatibleSubsidiaryConnection, "INCOMPATIBLE_SUBSIDIARY_CONNECTION", ""},
    {IncompatiblePrimaryPartner, "INCOMPATIBLE_PRIMARY_PARTNER", ""},
    {QualificationsAssociationLimitExceeded, "QUALIFICATIONS_ASSOCIATION_LIMIT_EXCEEDED", ""},
    {QualificationsAssociationNotFound, "QUALIFICATIONS_ASSOCIATION_NOT_FOUND", ""},
    {QualificationsAssociationExists, "QUALIFICATIONS_ASSOCIATION_EXISTS", ""},
    {IncompatibleSubsidiaryAuthorization, "INCOMPATIBLE_SUBSIDIARY_AUTHORIZATION", ""},
    {IncompatibleBusinessPlanDate, "INCOMPATIBLE_BUSINESS_PLAN_DATE", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {IncompatibleCatalog, "INCOMPATIBLE_CATALOG", ""},
    {IncompatibleLocation, "INCOMPATIBLE_LOCATION", ""},
    {IncompatibleBusinessPlanParentItem, "INCOMPATIBLE_BUSINESS_PLAN_PARENT_ITEM", ""},
    {IncompatibleBusinessPlanLinkedItem, "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", ""},
    {IncompatibleBusinessPlanItem, "INCOMPATIBLE_BUSINESS_PLAN_ITEM", ""},
    {IncompatibleAssociationResource, "INCOMPATIBLE_ASSOCIATION_RESOURCE", ""},
    {IncompatibleAnalysisDocument, "INCOMPATIBLE_ANALYSIS_DOCUMENT", ""},
    {IncompatibleBusinessPlanAssociation, "INCOMPATIBLE_BUSINESS_PLAN_ASSOCIATION", ""},
    {InternalProcessingError, "INTERNAL_PROCESSING_ERROR", ""},
    {ReworkNeeded, "REWORK_NEEDED", ""},
  )

  # Contains information about a business rule validation error that
  # occurred during an operation.
  class BusinessValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the business validation error.
    member message : ::String, "Message", required: true

    # **Required.**
    # A code identifying the specific business validation error.
    member code : (AWS::PartnerCentralAccount::BusinessValidationCode | ::String), "Code", converter: AWS::PartnerCentralAccount::Converters::BusinessValidationCode, required: true

    define_shape_methods
  end

  # Contains the business information required for verifying a company's
  # legal status and registration details within AWS Partner Central.
  class BusinessVerificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The official legal name of the business as registered with the
    # appropriate government authorities.
    member legal_name : ::String, "LegalName", required: true

    # **Required.**
    # The unique business registration identifier assigned by the government
    # or regulatory authority, such as a company registration number or tax
    # identification number.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The ISO 3166-1 alpha-2 country code where the business is legally
    # registered and operates.
    member country_code : ::String, "CountryCode", required: true

    # The specific legal jurisdiction or state where the business was
    # incorporated or registered, providing additional location context
    # beyond the country code.
    member jurisdiction_of_incorporation : ::String, "JurisdictionOfIncorporation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legal_name="
      io << "[REDACTED]"
      io << ", registration_id="
      io << "[REDACTED]"
      io << ", country_code="
      @country_code.inspect(io)
      io << ", jurisdiction_of_incorporation="
      @jurisdiction_of_incorporation.inspect(io)
      io << ">"
    end
  end

  # Contains the response information and results from a business
  # verification process, including any verification-specific data returned
  # by the verification service.
  class BusinessVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The business verification details that were processed and verified,
    # potentially including additional information discovered during the
    # verification process.
    member business_verification_details : AWS::PartnerCentralAccount::BusinessVerificationDetails, "BusinessVerificationDetails", required: true

    # A secure URL where the registrant can complete additional verification
    # steps, such as document upload or identity confirmation through a
    # third-party verification service.
    member completion_url : ::String, "CompletionUrl"

    # The timestamp when the completion URL expires and is no longer valid
    # for accessing the verification workflow.
    member completion_url_expires_at : ::Time, "CompletionUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " business_verification_details="
      io << "[REDACTED]"
      io << ", completion_url="
      @completion_url.inspect(io)
      io << ", completion_url_expires_at="
      @completion_url_expires_at.inspect(io)
      io << ">"
    end
  end

  class CancelBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The name of the business plan.
    member name : ::String, "Name", required: true

    # **Required.**
    # The end date of the business plan. Its UTC calendar year is the plan
    # year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The location that the business plan covers. Locations have four
    # levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    # sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    # 3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    # it.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # **Required.**
    # The narrative of the business plan, as Markdown text.
    member analysis_document : ::String, "AnalysisDocument", required: true

    # **Required.**
    # The status of the business plan. A plan has one of the following
    # statuses:
    #
    # - `DRAFT` - A new plan, or a plan that AWS asked you to change.
    # - `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    # - `ACTIVE` - AWS approved the plan.
    # - `CANCELED` - You or AWS canceled the plan. This status is final.
    # - `COMPLETED` - The plan's end date passed while the plan was
    #   `ACTIVE`. This status is final.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus, required: true

    # **Required.**
    # The date and time when the business plan was created, in ISO 8601
    # format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the business plan was last updated, in ISO 8601
    # format (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CancelBusinessPlanSubmissionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ID of the submission task to cancel. It must be the plan's most
    # recent submission task, and its status must be `IN_PROGRESS`.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelBusinessPlanSubmissionTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that the task submitted. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the submission task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the submission task, which is separate from the plan's
    # status. A submission task has one of the following statuses:
    #
    # - `IN_PROGRESS` - AWS is reviewing the plan.
    # - `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    # - `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #   process the submission. The plan is back in `DRAFT` status.
    # - `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #   `CancelBusinessPlan` canceled the submission.
    member status : (AWS::PartnerCentralAccount::BusinessPlanSubmissionTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanSubmissionTaskStatus, required: true

    # **Required.**
    # The date and time when the plan was submitted, in ISO 8601 format
    # (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the task failed. The response includes this field only
    # when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`, AWS asked
    # for changes: update the plan and submit it again. If the reason is
    # `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't process the
    # submission: submit the plan again.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class CancelConnectionInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation to cancel.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelConnectionInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation was canceled.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the canceled connection invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the canceled connection invitation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of connection that was being invited for.
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The timestamp when the connection invitation was originally created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the connection invitation was last updated
    # (canceled).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the other participant who was invited to connect.
    member other_participant_identifier : ::String, "OtherParticipantIdentifier", required: true

    # **Required.**
    # The type of participant (inviter or invitee) in the connection
    # invitation.
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType, required: true

    # **Required.**
    # The current status of the connection invitation (canceled).
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus, required: true

    # **Required.**
    # The message that was included with the original connection invitation.
    member invitation_message : ::String, "InvitationMessage", required: true

    # **Required.**
    # The email address of the person who sent the connection invitation.
    member inviter_email : ::String, "InviterEmail", required: true

    # **Required.**
    # The name of the person who sent the connection invitation.
    member inviter_name : ::String, "InviterName", required: true

    # The identifier of the connection associated with the canceled
    # invitation.
    member connection_id : ::String, "ConnectionId"

    # The timestamp when the connection invitation would have expired if not
    # canceled.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", other_participant_identifier="
      @other_participant_identifier.inspect(io)
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_message="
      @invitation_message.inspect(io)
      io << ", inviter_email="
      @inviter_email.inspect(io)
      io << ", inviter_name="
      io << "[REDACTED]"
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class CancelConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection to cancel.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The type of connection to cancel (e.g., reseller, distributor,
    # technology partner).
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The reason for canceling the connection, providing context for the
    # termination.
    member reason : ::String, "Reason", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection was canceled.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the canceled connection.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the canceled connection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The AWS account ID of the other participant in the canceled
    # connection.
    member other_participant_account_id : ::String, "OtherParticipantAccountId", required: true

    # **Required.**
    # The timestamp when the connection was last updated (canceled).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The list of connection types that were active before cancellation.
    member connection_types : ::Hash((AWS::PartnerCentralAccount::ConnectionType | ::String), AWS::PartnerCentralAccount::ConnectionTypeDetail), "ConnectionTypes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralAccount::ConnectionType, AWS::JSON::IdentityConverter(AWS::PartnerCentralAccount::ConnectionTypeDetail)), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", other_participant_account_id="
      @other_participant_account_id.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", connection_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelProfileUpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique identifier of the profile update task to cancel.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelProfileUpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the canceled profile update task.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the canceled profile update task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The details of the profile update task that was canceled.
    member task_details : AWS::PartnerCentralAccount::TaskDetails, "TaskDetails", required: true

    # **Required.**
    # The timestamp when the profile update task was started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the profile update task (canceled).
    member status : (AWS::PartnerCentralAccount::ProfileTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::ProfileTaskStatus, required: true

    # The timestamp when the profile update task was ended (canceled).
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of error details if any errors occurred during the profile
    # update task.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::ErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::CompletionStatus, CompletionStatus,
    {Completed, "COMPLETED", ""},
    {DidNotMeet, "DID_NOT_MEET", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The specific reason for the conflict.
    member reason : (AWS::PartnerCentralAccount::ConflictExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource. This typically occurs when trying to create a
  # resource that already exists or modify a resource that has been changed
  # by another process.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ConflictExceptionReason, ConflictExceptionReason,
    {ConflictClientToken, "CONFLICT_CLIENT_TOKEN", ""},
    {DuplicatePartner, "DUPLICATE_PARTNER", ""},
    {IncompatibleProfileState, "INCOMPATIBLE_PROFILE_STATE", ""},
    {IncompatiblePartnerProfileTaskState, "INCOMPATIBLE_PARTNER_PROFILE_TASK_STATE", ""},
    {DuplicateConnectionInvitation, "DUPLICATE_CONNECTION_INVITATION", ""},
    {IncompatibleConnectionInvitationState, "INCOMPATIBLE_CONNECTION_INVITATION_STATE", ""},
    {IncompatibleConnectionInvitationReceiver, "INCOMPATIBLE_CONNECTION_INVITATION_RECEIVER", ""},
    {DuplicateConnection, "DUPLICATE_CONNECTION", ""},
    {IncompatibleConnectionState, "INCOMPATIBLE_CONNECTION_STATE", ""},
    {IncompatibleConnectionPreferencesRevision, "INCOMPATIBLE_CONNECTION_PREFERENCES_REVISION", ""},
    {AccountAlreadyVerified, "ACCOUNT_ALREADY_VERIFIED", ""},
    {VerificationAlreadyInProgress, "VERIFICATION_ALREADY_IN_PROGRESS", ""},
    {IncompatibleQualificationsAssociationTaskState, "INCOMPATIBLE_QUALIFICATIONS_ASSOCIATION_TASK_STATE", ""},
    {DuplicateMetricName, "DUPLICATE_METRIC_NAME", ""},
    {IncompatibleTaskState, "INCOMPATIBLE_TASK_STATE", ""},
    {DuplicateBusinessPlanName, "DUPLICATE_BUSINESS_PLAN_NAME", ""},
    {IncompatibleBusinessPlanState, "INCOMPATIBLE_BUSINESS_PLAN_STATE", ""},
    {IncompatibleBusinessPlanLinkedItem, "INCOMPATIBLE_BUSINESS_PLAN_LINKED_ITEM", ""},
  )

  # Base structure containing common connection properties.
  class Connection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier that the connection belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection.
    member id : ::String, "Id", required: true

    # **Required.**
    # The AWS Resource Name (ARN) of the connection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The AWS account ID of the other participant in the connection.
    member other_participant_account_id : ::String, "OtherParticipantAccountId", required: true

    # **Required.**
    # The timestamp when the connection was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of connection.
    member connection_types : ::Hash((AWS::PartnerCentralAccount::ConnectionType | ::String), AWS::PartnerCentralAccount::ConnectionTypeDetail), "ConnectionTypes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralAccount::ConnectionType, AWS::JSON::IdentityConverter(AWS::PartnerCentralAccount::ConnectionTypeDetail)), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", other_participant_account_id="
      @other_participant_account_id.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", connection_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary view of a connection invitation containing key information
  # without full details.
  class ConnectionInvitationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection invitation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of connection being requested in the invitation.
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The timestamp when the connection invitation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the connection invitation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the other participant in the connection invitation.
    member other_participant_identifier : ::String, "OtherParticipantIdentifier", required: true

    # **Required.**
    # The type of participant (inviter or invitee) in the connection
    # invitation.
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType, required: true

    # **Required.**
    # The current status of the connection invitation.
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus, required: true

    # The identifier of the connection associated with this invitation.
    member connection_id : ::String, "ConnectionId"

    # The timestamp when the connection invitation will expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A summary view of an active connection between partners containing key
  # information.
  class ConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The AWS account ID of the other participant in the connection.
    member other_participant_account_id : ::String, "OtherParticipantAccountId", required: true

    # **Required.**
    # The timestamp when the connection was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A map of connection types and their summary information for this
    # connection.
    member connection_types : ::Hash((AWS::PartnerCentralAccount::ConnectionType | ::String), AWS::PartnerCentralAccount::ConnectionTypeSummary), "ConnectionTypes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralAccount::ConnectionType, AWS::JSON::IdentityConverter(AWS::PartnerCentralAccount::ConnectionTypeSummary)), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ConnectionType, ConnectionType,
    {OpportunityCollaboration, "OPPORTUNITY_COLLABORATION", ""},
    {Subsidiary, "SUBSIDIARY", ""},
  )

  # Detailed information about a specific connection type within a
  # connection.
  class ConnectionTypeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when this connection type was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The email address of the person who initiated this connection type.
    member inviter_email : ::String, "InviterEmail", required: true

    # **Required.**
    # The name of the person who initiated this connection type.
    member inviter_name : ::String, "InviterName", required: true

    # **Required.**
    # The current status of this connection type.
    member status : (AWS::PartnerCentralAccount::ConnectionTypeStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::ConnectionTypeStatus, required: true

    # **Required.**
    # Information about the other participant in this connection type.
    member other_participant : AWS::PartnerCentralAccount::Participant::Type, "OtherParticipant", converter: AWS::PartnerCentralAccount::Participant, required: true

    # The timestamp when this connection type was cancelled, if applicable.
    member canceled_at : ::Time, "CanceledAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the participant who cancelled this connection
    # type.
    member canceled_by : ::String, "CanceledBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created_at="
      @created_at.inspect(io)
      io << ", inviter_email="
      @inviter_email.inspect(io)
      io << ", inviter_name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", other_participant="
      @other_participant.inspect(io)
      io << ", canceled_at="
      @canceled_at.inspect(io)
      io << ", canceled_by="
      @canceled_by.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ConnectionTypeStatus, ConnectionTypeStatus,
    {Active, "ACTIVE", ""},
    {Canceled, "CANCELED", ""},
  )

  # Summary information about a specific connection type between partners.
  class ConnectionTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of this connection type (active, canceled, etc.).
    member status : (AWS::PartnerCentralAccount::ConnectionTypeStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::ConnectionTypeStatus, required: true

    # **Required.**
    # Information about the other participant in this connection type.
    member other_participant : AWS::PartnerCentralAccount::Participant::Type, "OtherParticipant", converter: AWS::PartnerCentralAccount::Participant, required: true

    define_shape_methods
  end

  class CreateBusinessPlanItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The type of the item. You can create items of the following types:
    #
    # - `GOAL` - A revenue objective for the plan year, with a target.
    # - `KPI` - A key performance indicator (KPI) that measures one of the
    #   predefined business plan metrics.
    # - `INITIATIVE` - A program that you run during the plan year.
    # - `ACTIVITY` - A task in an initiative.
    #
    # You can't create `PARTNERSHIP_GOAL` or `STRATEGIC_GOAL` items.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType, required: true

    # **Required.**
    # The name that you give the item. Required when you create or update an
    # item of any type. When you update an item, the name that you provide
    # replaces the current name.
    member name : ::String, "Name", required: true

    # The progress status of the item. If you don't provide a status when
    # you create an item, the status is `NOT_STARTED`. You can use the
    # following statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus

    # The person in your organization who owns the item. If you don't
    # provide an owner when you create an item, the item has no owner. When
    # you update an item, the owner doesn't change if you don't provide one.
    member owner : ::String, "Owner"

    # The location of the item. Locations have four levels: `GLOBAL`, a
    # geographic region such as `NORTH_AMERICA`, a sub-region such as
    # `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code such
    # as `CA`. Each level contains the levels below it. The item's location
    # must be the same as, or within, the location of the plan and of the
    # item's parent initiative. For example, in a plan whose location is
    # `NORTH_AMERICA`, an item can use `NORTH_AMERICA`, `CANADA_SUB_REGION`,
    # or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If you don't provide a
    # location when you create an item, the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    # follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The date and time when the item is due, in ISO 8601 format (UTC).
    # Applies only to initiatives and activities. After you set a due date,
    # you can change it but not remove it.
    member due_at : ::Time, "DueAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the initiative that contains the activity. The initiative
    # must be in the same plan. Required for activities and not allowed for
    # other item types.
    member parent_item_id : ::String, "ParentItemId"

    # The IDs of the goals and key performance indicators (KPIs) in the same
    # plan that the item contributes to. Applies only to initiatives and
    # activities. You can list up to 10 goals and 10 KPIs.
    #
    # When you update an item, the list that you provide replaces the
    # current list, and an empty list removes all contribution links. If you
    # send two updates to the same item at the same time, the update that
    # AWS Partner Central processes last takes effect.
    member contributes_to_item_ids : ::Array(::String), "ContributesToItemIds"

    # Keywords for the item, up to 20. When you update an item, the list
    # that you provide replaces the current list, and an empty list removes
    # all keywords.
    member keywords : ::Array(::String), "Keywords"

    # **Required.**
    # The content of the item, as a JSON document that follows the plan's
    # item schema. Its structure depends on the item's `Type` and, for an
    # activity, its `Stage`. To get the schema, call
    # `GetBusinessPlanItemSchema`.
    member detail : ::AWS::Document, "Detail", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", plan_identifier="
      @plan_identifier.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ", contributes_to_item_ids="
      @contributes_to_item_ids.inspect(io)
      io << ", keywords="
      @keywords.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateBusinessPlanItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that contains the item.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan that contains the
    # item. Items don't have ARNs.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The ID of the item.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The type of the item. An item has one of the following types:
    #
    # - `GOAL` - A revenue objective for the plan year, with a target.
    # - `KPI` - A key performance indicator (KPI) that measures one of the
    #   predefined business plan metrics.
    # - `INITIATIVE` - A program that you run during the plan year.
    # - `ACTIVITY` - A task in an initiative.
    # - `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #   AWS migrated to AWS Partner Central. You can't create items of this
    #   type.
    # - `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #   migrated to AWS Partner Central. You can't create items of this
    #   type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType, required: true

    # **Required.**
    # The progress status of the item. An item has one of the following
    # statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    #
    # You set `Status`. For goals and key performance indicators (KPIs), AWS
    # Partner Central also reports whether the item met its target in
    # `CompletionStatus`.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus, required: true

    # **Required.**
    # The content of the item, as a JSON document that follows the plan's
    # item schema. Its structure depends on the item's `Type` and, for an
    # activity, its `Stage`.
    member detail : ::AWS::Document, "Detail", required: true

    # **Required.**
    # The date and time when the item was created, in ISO 8601 format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the item was last updated, in ISO 8601 format
    # (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    member name : ::String, "Name"

    # The person in your organization who owns the item. The response
    # doesn't include this field if the item has no owner.
    member owner : ::String, "Owner"

    # Indicates whether a goal or key performance indicator (KPI) met its
    # target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    # value from the item's results, and you can't change it. The response
    # doesn't include this field for other item types, or until the outcome
    # is known.
    member completion_status : (AWS::PartnerCentralAccount::CompletionStatus | ::String), "CompletionStatus", converter: AWS::PartnerCentralAccount::Converters::CompletionStatus

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The date and time when the initiative or activity is due, in ISO 8601
    # format (UTC). The response doesn't include this field for other item
    # types, or if no due date is set.
    member due_at : ::Time, "DueAt", converter: AWS::JSON::DateTimeStringConverter

    # The location of the item. If the response doesn't include this field,
    # the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # For an activity, the ID of the initiative that contains it. The
    # response doesn't include this field for other item types.
    member parent_item_id : ::String, "ParentItemId"

    # For an initiative or activity, the IDs of the goals and key
    # performance indicators (KPIs) that it contributes to. The response
    # doesn't include this field for other item types, or if the item has no
    # contribution links.
    #
    # To get the types and names of these items, call
    # `ListBusinessPlanItems` with `ContributionByItemId` set to this item's
    # ID.
    member contributes_to_item_ids : ::Array(::String), "ContributesToItemIds"

    # The keywords of the item.
    member keywords : ::Array(::String), "Keywords"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_id="
      @plan_id.inspect(io)
      io << ", plan_arn="
      @plan_arn.inspect(io)
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", completion_status="
      @completion_status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ", contributes_to_item_ids="
      @contributes_to_item_ids.inspect(io)
      io << ", keywords="
      @keywords.inspect(io)
      io << ">"
    end
  end

  class CreateBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to create the business plan in. Use one of the following
    # values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the business plan. It must be unique among your business
    # plans in the catalog, including canceled and completed plans.
    member name : ::String, "Name", required: true

    # The end date of the business plan. You must provide this value. Its
    # UTC calendar year is the plan year, which must be the current year or
    # the next year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # The location that the business plan covers. Locations have four
    # levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    # sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    # 3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    # it.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # The narrative of the business plan, as Markdown text. If you don't
    # provide it, the plan starts with a narrative template.
    member analysis_document : ::String, "AnalysisDocument"

    # The tags to add to the business plan. Business plan responses don't
    # include tags. To get a plan's tags, call `ListTagsForResource`.
    member tags : ::Array(AWS::PartnerCentralAccount::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The name of the business plan.
    member name : ::String, "Name", required: true

    # **Required.**
    # The end date of the business plan. Its UTC calendar year is the plan
    # year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The location that the business plan covers. Locations have four
    # levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    # sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    # 3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    # it.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # **Required.**
    # The narrative of the business plan, as Markdown text.
    member analysis_document : ::String, "AnalysisDocument", required: true

    # **Required.**
    # The status of the business plan. A plan has one of the following
    # statuses:
    #
    # - `DRAFT` - A new plan, or a plan that AWS asked you to change.
    # - `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    # - `ACTIVE` - AWS approved the plan.
    # - `CANCELED` - You or AWS canceled the plan. This status is final.
    # - `COMPLETED` - The plan's end date passed while the plan was
    #   `ACTIVE`. This status is final.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus, required: true

    # **Required.**
    # The date and time when the business plan was created, in ISO 8601
    # format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the business plan was last updated, in ISO 8601
    # format (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CreateConnectionInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation will be
    # created.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The type of connection being requested (e.g., reseller, distributor,
    # technology partner).
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The email address of the person to send the connection invitation to.
    member email : ::String, "Email", required: true

    # **Required.**
    # A custom message to include with the connection invitation.
    member message : ::String, "Message", required: true

    # **Required.**
    # The name of the person sending the connection invitation.
    member name : ::String, "Name", required: true

    # **Required.**
    # The identifier of the organization or partner to invite for
    # connection.
    member receiver_identifier : ::String, "ReceiverIdentifier", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", email="
      @email.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", receiver_identifier="
      @receiver_identifier.inspect(io)
      io << ">"
    end
  end

  class CreateConnectionInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation was created.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the created connection invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created connection invitation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of connection being requested in the invitation.
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The timestamp when the connection invitation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the connection invitation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the organization or partner being invited.
    member other_participant_identifier : ::String, "OtherParticipantIdentifier", required: true

    # **Required.**
    # The type of participant (inviter or invitee) in the connection
    # invitation.
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType, required: true

    # **Required.**
    # The current status of the connection invitation (pending, accepted,
    # rejected, etc.).
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus, required: true

    # **Required.**
    # The custom message included with the connection invitation.
    member invitation_message : ::String, "InvitationMessage", required: true

    # **Required.**
    # The email address of the person who sent the connection invitation.
    member inviter_email : ::String, "InviterEmail", required: true

    # **Required.**
    # The name of the person who sent the connection invitation.
    member inviter_name : ::String, "InviterName", required: true

    # The identifier of the connection associated with this invitation.
    member connection_id : ::String, "ConnectionId"

    # The timestamp when the connection invitation will expire if not
    # responded to.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", other_participant_identifier="
      @other_participant_identifier.inspect(io)
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_message="
      @invitation_message.inspect(io)
      io << ", inviter_email="
      @inviter_email.inspect(io)
      io << ", inviter_name="
      io << "[REDACTED]"
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class CreatePartnerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the partner account will be created.
    member catalog : ::String, "Catalog", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The legal name of the organization becoming a partner.
    member legal_name : ::String, "LegalName", required: true

    # **Required.**
    # The primary type of solution or service the partner provides (e.g.,
    # consulting, software, managed services).
    member primary_solution_type : (AWS::PartnerCentralAccount::PrimarySolutionType | ::String), "PrimarySolutionType", converter: AWS::PartnerCentralAccount::Converters::PrimarySolutionType, required: true

    # **Required.**
    # The primary contact person for alliance and partnership matters.
    member alliance_lead_contact : AWS::PartnerCentralAccount::AllianceLeadContact, "AllianceLeadContact", required: true

    # **Required.**
    # The verification code sent to the alliance lead contact's email to
    # confirm account creation.
    member email_verification_code : ::String, "EmailVerificationCode", required: true

    # A list of tags to associate with the partner account for organization
    # and billing purposes.
    member tags : ::Array(AWS::PartnerCentralAccount::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", primary_solution_type="
      @primary_solution_type.inspect(io)
      io << ", alliance_lead_contact="
      io << "[REDACTED]"
      io << ", email_verification_code="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePartnerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the partner account was created.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the created partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The legal name of the partner organization.
    member legal_name : ::String, "LegalName", required: true

    # **Required.**
    # The timestamp when the partner account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The partner profile information including display name, description,
    # and other public details.
    member profile : AWS::PartnerCentralAccount::PartnerProfile, "Profile", required: true

    # **Required.**
    # The alliance lead contact information for the partner account.
    member alliance_lead_contact : AWS::PartnerCentralAccount::AllianceLeadContact, "AllianceLeadContact", required: true

    # The list of verified email domains associated with AWS training and
    # certification credentials for the partner organization.
    member aws_training_certification_email_domains : ::Array(AWS::PartnerCentralAccount::PartnerDomain), "AwsTrainingCertificationEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", profile="
      @profile.inspect(io)
      io << ", alliance_lead_contact="
      io << "[REDACTED]"
      io << ", aws_training_certification_email_domains="
      @aws_training_certification_email_domains.inspect(io)
      io << ">"
    end
  end

  class DeleteBusinessPlanAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The file name of the attachment to delete. To find it, call
    # `ListBusinessPlanAttachments` or
    # `GetBusinessPlanAttachmentImportTask`.
    member file_name : ::String, "FileName", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteBusinessPlanAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The details of the deleted attachment.
    member attachment : AWS::PartnerCentralAccount::AttachmentSummary, "Attachment", required: true

    define_shape_methods
  end

  class DeleteBusinessPlanItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the item to delete.
    member plan_item_id : ::String, "PlanItemId", required: true

    define_shape_methods
  end

  class DeleteBusinessPlanItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateAwsTrainingCertificationEmailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The domain name to disassociate from AWS training and certification.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateAwsTrainingCertificationEmailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the business plan item to unlink.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the opportunity or campaign to
    # unlink from the item.
    member association_resource_identifier : ::String, "AssociationResourceIdentifier", required: true

    define_shape_methods
  end

  class DisassociateBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains detailed information about an error that occurred during an
  # operation.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The locale or language code for the error message.
    member locale : ::String, "Locale", required: true

    # **Required.**
    # A human-readable description of the error.
    member message : ::String, "Message", required: true

    # **Required.**
    # A machine-readable code or reason for the error.
    member reason : (AWS::PartnerCentralAccount::ProfileValidationErrorReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::ProfileValidationErrorReason, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::FieldValidationCode, FieldValidationCode,
    {RequiredFieldMissing, "REQUIRED_FIELD_MISSING", ""},
    {DuplicateValue, "DUPLICATE_VALUE", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {InvalidStringFormat, "INVALID_STRING_FORMAT", ""},
    {TooManyValues, "TOO_MANY_VALUES", ""},
    {ActionNotPermitted, "ACTION_NOT_PERMITTED", ""},
    {InvalidEnumValue, "INVALID_ENUM_VALUE", ""},
    {InvalidDateRange, "INVALID_DATE_RANGE", ""},
  )

  # Contains information about a field-level validation error that occurred
  # during an operation.
  class FieldValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "Name", required: true

    # **Required.**
    # A description of the field validation error.
    member message : ::String, "Message", required: true

    # **Required.**
    # A code identifying the specific field validation error.
    member code : (AWS::PartnerCentralAccount::FieldValidationCode | ::String), "Code", converter: AWS::PartnerCentralAccount::Converters::FieldValidationCode, required: true

    define_shape_methods
  end

  class GetAllianceLeadContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetAllianceLeadContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The alliance lead contact information including name, email, and
    # business title.
    member alliance_lead_contact : AWS::PartnerCentralAccount::AllianceLeadContact, "AllianceLeadContact", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", alliance_lead_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBusinessPlanAttachmentImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the attachment import task. The task must belong to the plan
    # in `PlanIdentifier`.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class GetBusinessPlanAttachmentImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan to attach the file to. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the attachment import task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the attachment import task. An import task has one of
    # the following statuses:
    #
    # - `IN_PROGRESS` - The file isn't attached yet.
    # - `SUCCEEDED` - The file passed the malware and file type checks and
    #   is attached.
    # - `FAILED` - AWS Partner Central rejected the file, couldn't read it,
    #   or couldn't finish checking it in time. `ErrorDetailList` gives each
    #   reason. To try again, start a new attachment import task.
    # - `CANCELED` - Attachment import tasks don't use this status.
    member status : (AWS::PartnerCentralAccount::BusinessPlanAttachmentImportTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanAttachmentImportTaskStatus, required: true

    # **Required.**
    # The file name of the attachment, taken from the last segment of the
    # `FileUrl` path.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # The date and time when the task started, in ISO 8601 format (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ID of the business plan item that the attachment relates to. The
    # response includes this field only if you provided one when you started
    # the task.
    member plan_item_id : ::String, "PlanItemId"

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reasons that the task failed. The response includes this field
    # only when `Status` is `FAILED`.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class GetBusinessPlanAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The file name of the attachment. To find it, call
    # `ListBusinessPlanAttachments` or
    # `GetBusinessPlanAttachmentImportTask`.
    member file_name : ::String, "FileName", required: true

    define_shape_methods
  end

  class GetBusinessPlanAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The details of the attachment.
    member attachment : AWS::PartnerCentralAccount::AttachmentDetail, "Attachment", required: true

    # **Required.**
    # A presigned URL that you can use to download the file. The URL expires
    # after 15 minutes. To get a new URL, call `GetBusinessPlanAttachment`
    # again.
    member download_url : ::String, "DownloadUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", attachment="
      @attachment.inspect(io)
      io << ", download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBusinessPlanItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the item.
    member plan_item_id : ::String, "PlanItemId", required: true

    define_shape_methods
  end

  class GetBusinessPlanItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that contains the item.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan that contains the
    # item. Items don't have ARNs.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The ID of the item.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The type of the item. An item has one of the following types:
    #
    # - `GOAL` - A revenue objective for the plan year, with a target.
    # - `KPI` - A key performance indicator (KPI) that measures one of the
    #   predefined business plan metrics.
    # - `INITIATIVE` - A program that you run during the plan year.
    # - `ACTIVITY` - A task in an initiative.
    # - `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #   AWS migrated to AWS Partner Central. You can't create items of this
    #   type.
    # - `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #   migrated to AWS Partner Central. You can't create items of this
    #   type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType, required: true

    # **Required.**
    # The progress status of the item. An item has one of the following
    # statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    #
    # You set `Status`. For goals and key performance indicators (KPIs), AWS
    # Partner Central also reports whether the item met its target in
    # `CompletionStatus`.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus, required: true

    # **Required.**
    # The content of the item, as a JSON document that follows the plan's
    # item schema. Its structure depends on the item's `Type` and, for an
    # activity, its `Stage`.
    member detail : ::AWS::Document, "Detail", required: true

    # **Required.**
    # The date and time when the item was created, in ISO 8601 format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the item was last updated, in ISO 8601 format
    # (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    member name : ::String, "Name"

    # The person in your organization who owns the item. The response
    # doesn't include this field if the item has no owner.
    member owner : ::String, "Owner"

    # Indicates whether a goal or key performance indicator (KPI) met its
    # target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    # value from the item's results, and you can't change it. The response
    # doesn't include this field for other item types, or until the outcome
    # is known.
    member completion_status : (AWS::PartnerCentralAccount::CompletionStatus | ::String), "CompletionStatus", converter: AWS::PartnerCentralAccount::Converters::CompletionStatus

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The date and time when the initiative or activity is due, in ISO 8601
    # format (UTC). The response doesn't include this field for other item
    # types, or if no due date is set.
    member due_at : ::Time, "DueAt", converter: AWS::JSON::DateTimeStringConverter

    # The location of the item. If the response doesn't include this field,
    # the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # For an activity, the ID of the initiative that contains it. The
    # response doesn't include this field for other item types.
    member parent_item_id : ::String, "ParentItemId"

    # For an initiative or activity, the IDs of the goals and key
    # performance indicators (KPIs) that it contributes to. The response
    # doesn't include this field for other item types, or if the item has no
    # contribution links.
    #
    # To get the types and names of these items, call
    # `ListBusinessPlanItems` with `ContributionByItemId` set to this item's
    # ID.
    member contributes_to_item_ids : ::Array(::String), "ContributesToItemIds"

    # The keywords of the item.
    member keywords : ::Array(::String), "Keywords"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_id="
      @plan_id.inspect(io)
      io << ", plan_arn="
      @plan_arn.inspect(io)
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", completion_status="
      @completion_status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ", contributes_to_item_ids="
      @contributes_to_item_ids.inspect(io)
      io << ", keywords="
      @keywords.inspect(io)
      io << ">"
    end
  end

  class GetBusinessPlanItemSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    define_shape_methods
  end

  class GetBusinessPlanItemSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The JSON Schema (draft-07) document that describes the `Detail` of
    # each item type in the plan.
    member schema : ::AWS::Document, "Schema", required: true

    define_shape_methods
  end

  class GetBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The name of the business plan.
    member name : ::String, "Name", required: true

    # **Required.**
    # The end date of the business plan. Its UTC calendar year is the plan
    # year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The location that the business plan covers. Locations have four
    # levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    # sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    # 3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    # it.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # **Required.**
    # The narrative of the business plan, as Markdown text.
    member analysis_document : ::String, "AnalysisDocument", required: true

    # **Required.**
    # The status of the business plan. A plan has one of the following
    # statuses:
    #
    # - `DRAFT` - A new plan, or a plan that AWS asked you to change.
    # - `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    # - `ACTIVE` - AWS approved the plan.
    # - `CANCELED` - You or AWS canceled the plan. This status is final.
    # - `COMPLETED` - The plan's end date passed while the plan was
    #   `ACTIVE`. This status is final.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus, required: true

    # **Required.**
    # The date and time when the business plan was created, in ISO 8601
    # format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the business plan was last updated, in ISO 8601
    # format (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetBusinessPlanSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to get the settings for. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    define_shape_methods
  end

  class GetBusinessPlanSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether you allow AWS to make changes to your business plans
    # in the catalog. The value is `DISABLED` if you have never turned on
    # AWS engagement in the catalog.
    member allow_aws_engagement : (AWS::PartnerCentralAccount::AwsEngagement | ::String), "AllowAwsEngagement", converter: AWS::PartnerCentralAccount::Converters::AwsEngagement, required: true

    # The date and time when the setting last changed, in ISO 8601 format
    # (UTC). The response doesn't include this field if you have never
    # turned on AWS engagement in the catalog.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetBusinessPlanSubmissionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The ID of the submission task. The task must belong to the plan in
    # `PlanIdentifier`.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class GetBusinessPlanSubmissionTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that the task submitted. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the submission task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the submission task, which is separate from the plan's
    # status. A submission task has one of the following statuses:
    #
    # - `IN_PROGRESS` - AWS is reviewing the plan.
    # - `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    # - `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #   process the submission. The plan is back in `DRAFT` status.
    # - `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #   `CancelBusinessPlan` canceled the submission.
    member status : (AWS::PartnerCentralAccount::BusinessPlanSubmissionTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanSubmissionTaskStatus, required: true

    # **Required.**
    # The date and time when the plan was submitted, in ISO 8601 format
    # (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the task failed. The response includes this field only
    # when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`, AWS asked
    # for changes: update the plan and submit it again. If the reason is
    # `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't process the
    # submission: submit the plan again.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class GetConnectionInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetConnectionInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection invitation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of connection being requested in the invitation.
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The timestamp when the connection invitation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the connection invitation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the other participant in the connection invitation.
    member other_participant_identifier : ::String, "OtherParticipantIdentifier", required: true

    # **Required.**
    # The type of participant (inviter or invitee) in the connection
    # invitation.
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType, required: true

    # **Required.**
    # The current status of the connection invitation.
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus, required: true

    # **Required.**
    # The custom message included with the connection invitation.
    member invitation_message : ::String, "InvitationMessage", required: true

    # **Required.**
    # The email address of the person who sent the connection invitation.
    member inviter_email : ::String, "InviterEmail", required: true

    # **Required.**
    # The name of the person who sent the connection invitation.
    member inviter_name : ::String, "InviterName", required: true

    # The identifier of the connection associated with this invitation.
    member connection_id : ::String, "ConnectionId"

    # The timestamp when the connection invitation will expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", other_participant_identifier="
      @other_participant_identifier.inspect(io)
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_message="
      @invitation_message.inspect(io)
      io << ", inviter_email="
      @inviter_email.inspect(io)
      io << ", inviter_name="
      io << "[REDACTED]"
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class GetConnectionPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    define_shape_methods
  end

  class GetConnectionPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection preferences.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The access type setting for connections (e.g., open, restricted,
    # invitation-only).
    member access_type : (AWS::PartnerCentralAccount::AccessType | ::String), "AccessType", converter: AWS::PartnerCentralAccount::Converters::AccessType, required: true

    # **Required.**
    # The timestamp when the connection preferences were last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The revision number of the connection preferences for optimistic
    # locking.
    member revision : ::Int64, "Revision", required: true

    # A list of participant IDs that are excluded from connection requests
    # or interactions.
    member excluded_participant_ids : ::Array(::String), "ExcludedParticipantIds"

    define_shape_methods
  end

  class GetConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The AWS account ID of the other participant in the connection.
    member other_participant_account_id : ::String, "OtherParticipantAccountId", required: true

    # **Required.**
    # The timestamp when the connection was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The list of connection types active between the partners.
    member connection_types : ::Hash((AWS::PartnerCentralAccount::ConnectionType | ::String), AWS::PartnerCentralAccount::ConnectionTypeDetail), "ConnectionTypes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PartnerCentralAccount::ConnectionType, AWS::JSON::IdentityConverter(AWS::PartnerCentralAccount::ConnectionTypeDetail)), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", other_participant_account_id="
      @other_participant_account_id.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", connection_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPartnerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetPartnerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The legal name of the partner organization.
    member legal_name : ::String, "LegalName", required: true

    # **Required.**
    # The timestamp when the partner account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The partner profile information including display name, description,
    # and other public details.
    member profile : AWS::PartnerCentralAccount::PartnerProfile, "Profile", required: true

    # The list of verified email domains associated with AWS training and
    # certification credentials for the partner organization.
    member aws_training_certification_email_domains : ::Array(AWS::PartnerCentralAccount::PartnerDomain), "AwsTrainingCertificationEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", profile="
      @profile.inspect(io)
      io << ", aws_training_certification_email_domains="
      @aws_training_certification_email_domains.inspect(io)
      io << ">"
    end
  end

  class GetProfileUpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetProfileUpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile update task.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the profile update task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The details of the profile update task including what changes are
    # being made.
    member task_details : AWS::PartnerCentralAccount::TaskDetails, "TaskDetails", required: true

    # **Required.**
    # The timestamp when the profile update task was started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the profile update task (in progress, completed,
    # failed, etc.).
    member status : (AWS::PartnerCentralAccount::ProfileTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::ProfileTaskStatus, required: true

    # The timestamp when the profile update task was completed or failed.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of error details if any errors occurred during the profile
    # update task.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::ErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class GetProfileVisibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetProfileVisibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The visibility setting for the partner profile (public, private,
    # restricted, etc.).
    member visibility : (AWS::PartnerCentralAccount::ProfileVisibility | ::String), "Visibility", converter: AWS::PartnerCentralAccount::Converters::ProfileVisibility, required: true

    # **Required.**
    # The unique identifier of the partner profile.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class GetQualificationsAssociationDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which to look up the qualifications association. Valid
    # values: `AWS`, `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Your partner identifier. You can provide either a partner ID (for
    # example, `partner-abc123`) or a partner ARN. You must own this
    # identifier.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetQualificationsAssociationDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier echoed from the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies your partner
    # resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Your unique partner identifier in the AWS Partner Network.
    member id : ::String, "Id", required: true

    # **Required.**
    # The current qualifications association status. Valid values:
    # `ASSOCIATED` (the partner is associated with a primary),
    # `NOT_ASSOCIATED` (the partner has no active association).
    member status : (AWS::PartnerCentralAccount::QualificationsAssociationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::QualificationsAssociationStatus, required: true

    # The primary partner's profile and account identifiers. This field is
    # null when the status is `NOT_ASSOCIATED`.
    member primary_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "PrimaryPartner"

    # The list of all partner profile and account identifiers currently
    # associated under the primary partner. This field is null when the
    # status is `NOT_ASSOCIATED`.
    member associated_partners : ::Array(AWS::PartnerCentralAccount::QualificationsAssociationPartner), "AssociatedPartners"

    # The timestamp when the qualifications association was last updated, in
    # ISO 8601 format. This field is null when the status is
    # `NOT_ASSOCIATED`.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetQualificationsAssociationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which to look up the qualifications association task.
    # Valid values: `AWS`, `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Your partner identifier. You can provide either a partner ID (for
    # example, `partner-abc123`) or a partner ARN. You must own this
    # identifier.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetQualificationsAssociationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier echoed from the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies your partner
    # resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Your unique partner identifier in the AWS Partner Network.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the qualifications association task, in the
    # format `pqatask-[a-z2-7]{13}`.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The current status of the qualifications association task. Valid
    # values: `IN_PROGRESS`, `SUCCEEDED`.
    member status : (AWS::PartnerCentralAccount::QualificationsAssociationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::QualificationsAssociationTaskStatus, required: true

    # **Required.**
    # The primary partner's profile and account identifiers that the task is
    # associating qualifications with.
    member primary_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "PrimaryPartner", required: true

    # **Required.**
    # The timestamp when the qualifications association task started, in ISO
    # 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the qualifications association task ended, in ISO
    # 8601 format. This field is present only when the status is
    # `SUCCEEDED`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetQualificationsDisassociationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which to look up the qualifications disassociation
    # task. Valid values: `AWS`, `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Your partner identifier. You can provide either a partner ID (for
    # example, `partner-abc123`) or a partner ARN. You must own this
    # identifier.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class GetQualificationsDisassociationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier echoed from the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies your partner
    # resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Your unique partner identifier in the AWS Partner Network.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the qualifications disassociation task, in
    # the format `pqdtask-[a-z2-7]{13}`.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The current status of the qualifications disassociation task. Valid
    # values: `IN_PROGRESS`, `SUCCEEDED`.
    member status : (AWS::PartnerCentralAccount::QualificationsDisassociationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::QualificationsDisassociationTaskStatus, required: true

    # **Required.**
    # The primary partner's profile and account identifiers that the task is
    # disassociating qualifications from.
    member associated_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "AssociatedPartner", required: true

    # **Required.**
    # The timestamp when the qualifications disassociation task started, in
    # ISO 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the qualifications disassociation task ended, in
    # ISO 8601 format. This field is present only when the status is
    # `SUCCEEDED`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of verification to retrieve information for. Valid values
    # include business verification for company registration details and
    # registrant verification for individual identity confirmation.
    member verification_type : (AWS::PartnerCentralAccount::VerificationType | ::String), "VerificationType", converter: AWS::PartnerCentralAccount::Converters::VerificationType, required: true

    define_shape_methods
  end

  class GetVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of verification that was requested and processed.
    member verification_type : (AWS::PartnerCentralAccount::VerificationType | ::String), "VerificationType", converter: AWS::PartnerCentralAccount::Converters::VerificationType, required: true

    # **Required.**
    # The current status of the verification process. Possible values
    # include pending, in-progress, completed, failed, or expired.
    member verification_status : (AWS::PartnerCentralAccount::VerificationStatus | ::String), "VerificationStatus", converter: AWS::PartnerCentralAccount::Converters::VerificationStatus, required: true

    # **Required.**
    # Detailed response information specific to the type of verification
    # performed, including any verification-specific data or results.
    member verification_response_details : AWS::PartnerCentralAccount::VerificationResponseDetails::Type, "VerificationResponseDetails", converter: AWS::PartnerCentralAccount::VerificationResponseDetails, required: true

    # **Required.**
    # The timestamp when the verification process was initiated.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional information explaining the current verification status,
    # particularly useful when the status indicates a failure or requires
    # additional action.
    member verification_status_reason : ::String, "VerificationStatusReason"

    # The timestamp when the verification process was completed. This field
    # is null if the verification is still in progress.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " verification_type="
      @verification_type.inspect(io)
      io << ", verification_status="
      @verification_status.inspect(io)
      io << ", verification_response_details="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", verification_status_reason="
      @verification_status_reason.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ">"
    end
  end

  # Contains the partner's headquarters location using International
  # Organization for Standardization (ISO) 3166 country and subdivision
  # codes.
  class Headquarters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ISO 3166-1 alpha-2 country code of the partner's headquarters. For
    # example, `US`, `BR`, or `DE`.
    member country_code : ::String, "CountryCode", required: true

    # **Required.**
    # The subdivision portion of the ISO 3166-2 code for the partner's
    # headquarters (for example, `SP` from `BR-SP`, `NSW` from `AU-NSW`, or
    # `13` from `JP-13`).
    member subdivision_code : ::String, "SubdivisionCode", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::IndustrySegment, IndustrySegment,
    {AgricultureMining, "AGRICULTURE_MINING", ""},
    {Biotechnology, "BIOTECHNOLOGY", ""},
    {BusinessConsumerServices, "BUSINESS_CONSUMER_SERVICES", ""},
    {BusinessServ, "BUSINESS_SERV", ""},
    {Communications, "COMMUNICATIONS", ""},
    {ComputerHardware, "COMPUTER_HARDWARE", ""},
    {ComputersElectronics, "COMPUTERS_ELECTRONICS", ""},
    {ComputerSoftware, "COMPUTER_SOFTWARE", ""},
    {ConsumerGoods, "CONSUMER_GOODS", ""},
    {ConsumerRelated, "CONSUMER_RELATED", ""},
    {Education, "EDUCATION", ""},
    {EnergyUtilities, "ENERGY_UTILITIES", ""},
    {FinancialServices, "FINANCIAL_SERVICES", ""},
    {Gaming, "GAMING", ""},
    {Government, "GOVERNMENT", ""},
    {GovernmentEducationPublicServices, "GOVERNMENT_EDUCATION_PUBLIC_SERVICES", ""},
    {Healthcare, "HEALTHCARE", ""},
    {HealthcarePharmaceuticalsBiotech, "HEALTHCARE_PHARMACEUTICALS_BIOTECH", ""},
    {IndustrialEnergy, "INDUSTRIAL_ENERGY", ""},
    {InternetSpecific, "INTERNET_SPECIFIC", ""},
    {LifeSciences, "LIFE_SCIENCES", ""},
    {Manufacturing, "MANUFACTURING", ""},
    {MediaEntertainmentLeisure, "MEDIA_ENTERTAINMENT_LEISURE", ""},
    {MediaEntertainment, "MEDIA_ENTERTAINMENT", ""},
    {MedicalHealth, "MEDICAL_HEALTH", ""},
    {NonProfitOrganization, "NON_PROFIT_ORGANIZATION", ""},
    {Other, "OTHER", ""},
    {ProfessionalServices, "PROFESSIONAL_SERVICES", ""},
    {RealEstateConstruction, "REAL_ESTATE_CONSTRUCTION", ""},
    {Retail, "RETAIL", ""},
    {RetailWholesaleDistribution, "RETAIL_WHOLESALE_DISTRIBUTION", ""},
    {SemiconductorElectr, "SEMICONDUCTOR_ELECTR", ""},
    {SoftwareInternet, "SOFTWARE_INTERNET", ""},
    {Telecommunications, "TELECOMMUNICATIONS", ""},
    {TransportationLogistics, "TRANSPORTATION_LOGISTICS", ""},
    {TravelHospitality, "TRAVEL_HOSPITALITY", ""},
    {WholesaleDistribution, "WHOLESALE_DISTRIBUTION", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occurred while processing the request. This is
  # typically a temporary condition and the request may be retried.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::InvitationStatus, InvitationStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Canceled, "CANCELED", ""},
    {Expired, "EXPIRED", ""},
  )

  class ListBusinessPlanAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to list associations in. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    # The business plan, to list only that plan's associations. Specify one
    # of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier"

    # The Amazon Resource Name (ARN) of an opportunity or campaign, to list
    # only its associations.
    member association_resource_identifier : ::String, "AssociationResourceIdentifier"

    define_shape_methods
  end

  class ListBusinessPlanAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The associations on this page. A page can be empty while more results
    # remain.
    member associations : ::Array(AWS::PartnerCentralAccount::AssociationSummary), "Associations", required: true

    # The token for the next page of results. A page can contain fewer
    # results than `MaxResults`, or none, while more results remain. The
    # response doesn't include this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanAttachmentImportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanAttachmentImportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attachment import tasks of the plan, newest first. The list is
    # empty if the plan has no import tasks.
    member tasks : ::Array(AWS::PartnerCentralAccount::BusinessPlanAttachmentImportTask), "Tasks", required: true

    # The token for the next page of results. The response doesn't include
    # this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # The ID of a business plan item, to list only the attachments that
    # relate to it.
    member plan_item_id : ::String, "PlanItemId"

    # The maximum number of results to return in one page. The default is
    # 25. If you specify a value greater than 50, a page contains at most 50
    # attachments.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attachments on this page, in file name order. A page can contain
    # fewer results than `MaxResults`, or none, while more results remain.
    member attachment_summary_list : ::Array(AWS::PartnerCentralAccount::AttachmentSummary), "AttachmentSummaryList", required: true

    # The token for the next page of results. A page can contain fewer
    # results than `MaxResults`, or none, while more results remain. The
    # response doesn't include this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    # Lists only changes to the plan (`PLAN`) or only changes to its items
    # (`ITEM`). You can't use `PLAN` with `PlanItemId` or `Type`.
    member scope : (AWS::PartnerCentralAccount::BusinessPlanHistoryScope | ::String), "Scope", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanHistoryScope

    # The ID of an item, to list only the changes to that item. The history
    # of a deleted item remains available.
    member plan_item_id : ::String, "PlanItemId"

    # An item type, to list only the changes to items of that type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType

    define_shape_methods
  end

  class ListBusinessPlanHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The history entries on this page, newest first. The list is empty if
    # no entry matches the request.
    member entries : ::Array(AWS::PartnerCentralAccount::BusinessPlanHistoryEntry), "Entries", required: true

    # The token for the next page of results. The response doesn't include
    # this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBusinessPlanItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to list items in. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    # The business plan, to list only that plan's items. If you don't
    # provide it, the operation lists the items of all your plans in the
    # catalog. Required when you use `ContributionByItemId` or
    # `ContributionToItemId`. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier"

    # Lists only items of this type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType

    # Lists only items with this status.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus

    # Lists only items with exactly this location. A geographic region such
    # as `NORTH_AMERICA` doesn't match items whose location is a sub-region
    # or country in that region.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # The ID of an initiative, to list its activities.
    member parent_item_id : ::String, "ParentItemId"

    # The ID of an initiative or activity, to list the goals and key
    # performance indicators (KPIs) that it contributes to. The results list
    # the most recent contribution link first. Requires `PlanIdentifier`.
    # You can't use it with `ContributionToItemId`.
    member contribution_by_item_id : ::String, "ContributionByItemId"

    # The ID of a goal or key performance indicator (KPI), to list the
    # initiatives and activities that contribute to it. The results list the
    # most recent contribution link first. Requires `PlanIdentifier`. You
    # can't use it with `ContributionByItemId`.
    member contribution_to_item_id : ::String, "ContributionToItemId"

    define_shape_methods
  end

  class ListBusinessPlanItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items on this page.
    member business_plan_item_summary_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanItemSummary), "BusinessPlanItemSummaryList", required: true

    # The token for the next page of results. A page can contain fewer
    # results than `MaxResults`, or none, while more results remain. The
    # response doesn't include this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " business_plan_item_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBusinessPlanSubmissionTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlanSubmissionTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The submission tasks of the plan, newest first. The list is empty if
    # the plan has never been submitted.
    member tasks : ::Array(AWS::PartnerCentralAccount::BusinessPlanSubmissionTask), "Tasks", required: true

    # The token for the next page of results. The response doesn't include
    # this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBusinessPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to list business plans in. Use one of the following
    # values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in one page. The default is
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "NextToken"

    # Lists only plans with this status.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus

    # Lists only plans whose name contains this text. The match isn't case
    # sensitive.
    member name : ::String, "Name"

    # Lists only plans with exactly this location. A geographic region such
    # as `NORTH_AMERICA` doesn't match plans whose location is a sub-region
    # or country in that region.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # Lists only plans whose end date is on or after this date and time.
    member ended_after : ::Time, "EndedAfter", converter: AWS::JSON::DateTimeStringConverter

    # Lists only plans whose end date is before this date and time.
    member ended_before : ::Time, "EndedBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class ListBusinessPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The business plans on this page, most recently updated first.
    member business_plan_summary_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanSummary), "BusinessPlanSummaryList", required: true

    # The token for the next page of results. A page can contain fewer
    # results than `MaxResults`, or none, while more results remain. The
    # response doesn't include this field when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # The token for retrieving the next page of results in paginated
    # responses.
    member next_token : ::String, "NextToken"

    # Filter results by connection type (e.g., reseller, distributor,
    # technology partner).
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType

    # The maximum number of connection invitations to return in a single
    # response.
    member max_results : ::Int32, "MaxResults"

    # Filter results by specific participant identifiers.
    member other_participant_identifiers : ::Array(::String), "OtherParticipantIdentifiers"

    # Filter results by participant type (inviter or invitee).
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType

    # Filter results by invitation status (pending, accepted, rejected,
    # canceled, expired).
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus

    define_shape_methods
  end

  class ListConnectionInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of connection invitation summaries matching the specified
    # criteria.
    member connection_invitation_summaries : ::Array(AWS::PartnerCentralAccount::ConnectionInvitationSummary), "ConnectionInvitationSummaries", required: true

    # The token for retrieving the next page of results if more results are
    # available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # The token for retrieving the next page of results in paginated
    # responses.
    member next_token : ::String, "NextToken"

    # Filter results by connection type (e.g., reseller, distributor,
    # technology partner).
    member connection_type : ::String, "ConnectionType"

    # The maximum number of connections to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # Filter results by specific participant identifiers.
    member other_participant_identifiers : ::Array(::String), "OtherParticipantIdentifiers"

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of connection summaries matching the specified criteria.
    member connection_summaries : ::Array(AWS::PartnerCentralAccount::ConnectionSummary), "ConnectionSummaries", required: true

    # The token for retrieving the next page of results if more results are
    # available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPartnersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to list partners from.
    member catalog : ::String, "Catalog", required: true

    # The token for retrieving the next page of results in paginated
    # responses.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPartnersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of partner summaries including basic information about each
    # partner account.
    member partner_summary_list : ::Array(AWS::PartnerCentralAccount::PartnerSummary), "PartnerSummaryList", required: true

    # The token for retrieving the next page of results if more results are
    # available.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partner_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that the tags are
    # associated with.
    member resource_arn : ::String, "ResourceArn", required: true

    # A list of tags associated with the specified resource.
    member tags : ::Array(AWS::PartnerCentralAccount::Tag), "Tags"

    define_shape_methods
  end

  # Contains localized content for a partner profile in a specific language
  # or locale.
  class LocalizedContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The localized display name for the partner.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The localized description of the partner's business and services.
    member description : ::String, "Description", required: true

    # **Required.**
    # The localized website URL for the partner.
    member website_url : ::String, "WebsiteUrl", required: true

    # **Required.**
    # The URL to the partner's logo image for this locale.
    member logo_url : ::String, "LogoUrl", required: true

    # **Required.**
    # The locale or language code for the localized content.
    member locale : ::String, "Locale", required: true

    define_shape_methods
  end

  # Represents a participant in a partner connection, containing their profile
  # and account information.
  module Participant
    module Readers
      define_variant_readers(
        {as_partner_profile, Variants::PartnerProfile, AWS::PartnerCentralAccount::PartnerProfileSummary},
        {as_seller_profile, Variants::SellerProfile, AWS::PartnerCentralAccount::SellerProfileSummary},
        {as_account, Variants::Account, AWS::PartnerCentralAccount::AccountSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The partner profile information for the participant.
      class PartnerProfile
        getter value : AWS::PartnerCentralAccount::PartnerProfileSummary

        def initialize(@value : AWS::PartnerCentralAccount::PartnerProfileSummary)
        end

        include Readers
        override_variant_reader(as_partner_profile, AWS::PartnerCentralAccount::PartnerProfileSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::PartnerProfileSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The seller profile information for the participant.
      class SellerProfile
        getter value : AWS::PartnerCentralAccount::SellerProfileSummary

        def initialize(@value : AWS::PartnerCentralAccount::SellerProfileSummary)
        end

        include Readers
        override_variant_reader(as_seller_profile, AWS::PartnerCentralAccount::SellerProfileSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::SellerProfileSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The AWS account information for the participant.
      class Account
        getter value : AWS::PartnerCentralAccount::AccountSummary

        def initialize(@value : AWS::PartnerCentralAccount::AccountSummary)
        end

        include Readers
        override_variant_reader(as_account, AWS::PartnerCentralAccount::AccountSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::AccountSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PartnerProfile | Variants::SellerProfile | Variants::Account | Unknown

    define_variant_factories(
      {partner_profile, PartnerProfile, AWS::PartnerCentralAccount::PartnerProfileSummary},
      {seller_profile, SellerProfile, AWS::PartnerCentralAccount::SellerProfileSummary},
      {account, Account, AWS::PartnerCentralAccount::AccountSummary},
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
                 when "PartnerProfile" then Variants::PartnerProfile.new(pull)
                 when "SellerProfile"  then Variants::SellerProfile.new(pull)
                 when "Account"        then Variants::Account.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Participant",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Participant",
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
              in Variants::PartnerProfile then "PartnerProfile"
              in Variants::SellerProfile  then "SellerProfile"
              in Variants::Account        then "Account"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralAccount::Participant::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralAccount::Participant.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralAccount::Participant.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralAccount::Participant.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralAccount::Participant.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ParticipantType, ParticipantType,
    {Sender, "SENDER", ""},
    {Receiver, "RECEIVER", ""},
  )

  # Represents a verified domain associated with a partner account.
  class PartnerDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain name that has been verified for the partner account.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The timestamp when the domain was registered and verified for the
    # partner account.
    member registered_at : ::Time, "RegisteredAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains comprehensive profile information for a partner including
  # public-facing details.
  class PartnerProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The public display name for the partner organization.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # A description of the partner's business, services, and capabilities.
    member description : ::String, "Description", required: true

    # **Required.**
    # The partner's primary website URL.
    member website_url : ::String, "WebsiteUrl", required: true

    # **Required.**
    # The URL to the partner's logo image.
    member logo_url : ::String, "LogoUrl", required: true

    # **Required.**
    # The primary type of solution or service the partner provides.
    member primary_solution_type : (AWS::PartnerCentralAccount::PrimarySolutionType | ::String), "PrimarySolutionType", converter: AWS::PartnerCentralAccount::Converters::PrimarySolutionType, required: true

    # **Required.**
    # The industry segments or verticals that the partner serves.
    member industry_segments : ::Array((AWS::PartnerCentralAccount::IndustrySegment | ::String)), "IndustrySegments", converter: ::JSON::ArrayConverter(AWS::PartnerCentralAccount::Converters::IndustrySegment), required: true

    # **Required.**
    # The source locale used for automatic translation of profile content.
    member translation_source_locale : ::String, "TranslationSourceLocale", required: true

    # A list of localized content versions for different languages and
    # regions.
    member localized_contents : ::Array(AWS::PartnerCentralAccount::LocalizedContent), "LocalizedContents"

    # The ISO 3166 country and subdivision codes for the partner's
    # headquarters location. If no headquarters location is set, this field
    # is not included in the response.
    member headquarters : AWS::PartnerCentralAccount::Headquarters, "Headquarters"

    # The unique identifier of the partner profile.
    member profile_id : ::String, "ProfileId"

    define_shape_methods
  end

  # A summary view of a partner profile containing basic identifying
  # information.
  class PartnerProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the partner profile.
    member id : ::String, "Id", required: true

    # **Required.**
    # The display name of the partner.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # A summary view of a partner account containing basic information for
  # listing purposes.
  class PartnerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The legal name of the partner organization.
    member legal_name : ::String, "LegalName", required: true

    # **Required.**
    # The timestamp when the partner account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::PrimarySolutionType, PrimarySolutionType,
    {SoftwareProducts, "SOFTWARE_PRODUCTS", ""},
    {ConsultingServices, "CONSULTING_SERVICES", ""},
    {ProfessionalServices, "PROFESSIONAL_SERVICES", ""},
    {ManagedServices, "MANAGED_SERVICES", ""},
    {HardwareProducts, "HARDWARE_PRODUCTS", ""},
    {CommunicationServices, "COMMUNICATION_SERVICES", ""},
    {ValueAddedResaleAwsServices, "VALUE_ADDED_RESALE_AWS_SERVICES", ""},
    {TrainingServices, "TRAINING_SERVICES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ProfileTaskStatus, ProfileTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ProfileValidationErrorReason, ProfileValidationErrorReason,
    {InvalidContent, "INVALID_CONTENT", ""},
    {DuplicateProfile, "DUPLICATE_PROFILE", ""},
    {InvalidLogo, "INVALID_LOGO", ""},
    {InvalidLogoUrl, "INVALID_LOGO_URL", ""},
    {InvalidLogoFile, "INVALID_LOGO_FILE", ""},
    {InvalidLogoSize, "INVALID_LOGO_SIZE", ""},
    {InvalidWebsiteUrl, "INVALID_WEBSITE_URL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ProfileVisibility, ProfileVisibility,
    {Private, "PRIVATE", ""},
    {Public, "PUBLIC", ""},
  )

  class PutAllianceLeadContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The alliance lead contact information to set for the partner account.
    member alliance_lead_contact : AWS::PartnerCentralAccount::AllianceLeadContact, "AllianceLeadContact", required: true

    # The verification code sent to the alliance lead contact's email to
    # confirm the update.
    member email_verification_code : ::String, "EmailVerificationCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", alliance_lead_contact="
      io << "[REDACTED]"
      io << ", email_verification_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutAllianceLeadContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The updated alliance lead contact information.
    member alliance_lead_contact : AWS::PartnerCentralAccount::AllianceLeadContact, "AllianceLeadContact", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", alliance_lead_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutBusinessPlanSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog to update the settings for. The setting applies only to
    # this catalog. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # Specifies whether you allow AWS to make changes to your business plans
    # in the catalog. If you don't provide a value, the current value
    # doesn't change.
    member allow_aws_engagement : (AWS::PartnerCentralAccount::AwsEngagement | ::String), "AllowAwsEngagement", converter: AWS::PartnerCentralAccount::Converters::AwsEngagement

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutBusinessPlanSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether you allow AWS to make changes to your business plans
    # in the catalog.
    member allow_aws_engagement : (AWS::PartnerCentralAccount::AwsEngagement | ::String), "AllowAwsEngagement", converter: AWS::PartnerCentralAccount::Converters::AwsEngagement, required: true

    # The date and time when the setting last changed, in ISO 8601 format
    # (UTC). If the request didn't change the setting, this is the time of
    # the earlier change. The response doesn't include this field if the
    # setting has never been set in the catalog.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class PutProfileVisibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The visibility setting to apply to the partner profile.
    member visibility : (AWS::PartnerCentralAccount::ProfileVisibility | ::String), "Visibility", converter: AWS::PartnerCentralAccount::Converters::ProfileVisibility, required: true

    define_shape_methods
  end

  class PutProfileVisibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the partner account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The updated visibility setting for the partner profile.
    member visibility : (AWS::PartnerCentralAccount::ProfileVisibility | ::String), "Visibility", converter: AWS::PartnerCentralAccount::Converters::ProfileVisibility, required: true

    # **Required.**
    # The unique identifier of the partner profile.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  # Identifies a partner in a qualifications association group. Contains the
  # partner's profile identifier and AWS account identifier. In requests,
  # provide at least one of `ProfileId` or `AccountId`. In responses, both
  # fields are populated.
  class QualificationsAssociationPartner
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the partner profile, in the format
    # `pprofile-*`. Required in requests if `AccountId` is not provided.
    member profile_id : ::String, "ProfileId"

    # The 12-digit AWS account ID linked to the partner profile. Required in
    # requests if `ProfileId` is not provided.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  # The current state of a partner qualifications association. Valid values:
  # `ASSOCIATED` (the partner is associated with a primary),
  # `NOT_ASSOCIATED` (the partner has no active association).
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::QualificationsAssociationStatus, QualificationsAssociationStatus,
    {Associated, "ASSOCIATED", ""},
    {NotAssociated, "NOT_ASSOCIATED", ""},
  )

  # The current status of a qualifications association task. Valid values:
  # `IN_PROGRESS` (task is running), `SUCCEEDED` (task completed
  # successfully).
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::QualificationsAssociationTaskStatus, QualificationsAssociationTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # The current status of a qualifications disassociation task. Valid
  # values: `IN_PROGRESS` (task is running), `SUCCEEDED` (task completed
  # successfully).
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::QualificationsDisassociationTaskStatus, QualificationsDisassociationTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Contains the personal information required for verifying an individual's
  # identity as part of the partner registration process in AWS Partner
  # Central.
  class RegistrantVerificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the response information from a registrant verification
  # process, including any verification-specific data and next steps for the
  # individual verification workflow.
  class RegistrantVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A secure URL where the registrant can complete additional verification
    # steps, such as document upload or identity confirmation through a
    # third-party verification service.
    member completion_url : ::String, "CompletionUrl", required: true

    # **Required.**
    # The timestamp when the completion URL expires and is no longer valid
    # for accessing the verification workflow.
    member completion_url_expires_at : ::Time, "CompletionUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class RejectConnectionInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation exists.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the connection invitation to reject.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # The reason for rejecting the connection invitation.
    member reason : ::String, "Reason"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RejectConnectionInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier where the connection invitation was rejected.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the rejected connection invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rejected connection invitation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of connection that was being invited for.
    member connection_type : (AWS::PartnerCentralAccount::ConnectionType | ::String), "ConnectionType", converter: AWS::PartnerCentralAccount::Converters::ConnectionType, required: true

    # **Required.**
    # The timestamp when the connection invitation was originally created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the connection invitation was last updated
    # (rejected).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the other participant who sent the invitation.
    member other_participant_identifier : ::String, "OtherParticipantIdentifier", required: true

    # **Required.**
    # The type of participant (inviter or invitee) in the connection
    # invitation.
    member participant_type : (AWS::PartnerCentralAccount::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralAccount::Converters::ParticipantType, required: true

    # **Required.**
    # The current status of the connection invitation (rejected).
    member status : (AWS::PartnerCentralAccount::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::InvitationStatus, required: true

    # **Required.**
    # The message that was included with the original connection invitation.
    member invitation_message : ::String, "InvitationMessage", required: true

    # **Required.**
    # The email address of the person who sent the connection invitation.
    member inviter_email : ::String, "InviterEmail", required: true

    # **Required.**
    # The name of the person who sent the connection invitation.
    member inviter_name : ::String, "InviterName", required: true

    # The identifier of the connection associated with the rejected
    # invitation.
    member connection_id : ::String, "ConnectionId"

    # The timestamp when the connection invitation would have expired.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", other_participant_identifier="
      @other_participant_identifier.inspect(io)
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_message="
      @invitation_message.inspect(io)
      io << ", inviter_email="
      @inviter_email.inspect(io)
      io << ", inviter_name="
      io << "[REDACTED]"
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The specific reason why the resource was not found.
    member reason : (AWS::PartnerCentralAccount::ResourceNotFoundExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::ResourceNotFoundExceptionReason

    define_shape_methods
  end

  # The specified resource could not be found. This may occur when
  # referencing a resource that does not exist or has been deleted.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ResourceNotFoundExceptionReason, ResourceNotFoundExceptionReason,
    {PartnerNotFound, "PARTNER_NOT_FOUND", ""},
    {PartnerProfileNotFound, "PARTNER_PROFILE_NOT_FOUND", ""},
    {PartnerProfileTaskNotFound, "PARTNER_PROFILE_TASK_NOT_FOUND", ""},
    {PartnerDomainNotFound, "PARTNER_DOMAIN_NOT_FOUND", ""},
    {SenderProfileNotFound, "SENDER_PROFILE_NOT_FOUND", ""},
    {ReceiverProfileNotFound, "RECEIVER_PROFILE_NOT_FOUND", ""},
    {ConnectionInvitationNotFound, "CONNECTION_INVITATION_NOT_FOUND", ""},
    {ConnectionNotFound, "CONNECTION_NOT_FOUND", ""},
    {VerificationNotFound, "VERIFICATION_NOT_FOUND", ""},
    {QualificationsAssociationTaskNotFound, "QUALIFICATIONS_ASSOCIATION_TASK_NOT_FOUND", ""},
    {QualificationsDisassociationTaskNotFound, "QUALIFICATIONS_DISASSOCIATION_TASK_NOT_FOUND", ""},
    {BusinessPlanNotFound, "BUSINESS_PLAN_NOT_FOUND", ""},
    {BusinessPlanItemNotFound, "BUSINESS_PLAN_ITEM_NOT_FOUND", ""},
    {BusinessPlanAttachmentNotFound, "BUSINESS_PLAN_ATTACHMENT_NOT_FOUND", ""},
    {BusinessPlanSubmissionTaskNotFound, "BUSINESS_PLAN_SUBMISSION_TASK_NOT_FOUND", ""},
    {BusinessPlanAttachmentImportTaskNotFound, "BUSINESS_PLAN_ATTACHMENT_IMPORT_TASK_NOT_FOUND", ""},
  )

  # A summary view of a seller profile containing basic identifying
  # information.
  class SellerProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the seller profile.
    member id : ::String, "Id", required: true

    # **Required.**
    # The display name of the seller.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class SendEmailVerificationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The email address to send the verification code to.
    member email : ::String, "Email", required: true

    define_shape_methods
  end

  class SendEmailVerificationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The specific reason for the service quota being exceeded.
    member reason : (AWS::PartnerCentralAccount::ServiceQuotaExceededExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::ServiceQuotaExceededExceptionReason

    define_shape_methods
  end

  # The request was rejected because it would exceed a service quota or
  # limit. This may occur when trying to create more resources than allowed
  # by the service limits.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {LimitExceededNumberOfEmail, "LIMIT_EXCEEDED_NUMBER_OF_EMAIL", ""},
    {LimitExceededNumberOfDomain, "LIMIT_EXCEEDED_NUMBER_OF_DOMAIN", ""},
    {LimitExceededNumberOfConnectionInvitationPerDay, "LIMIT_EXCEEDED_NUMBER_OF_CONNECTION_INVITATION_PER_DAY", ""},
    {LimitExceededNumberOfActiveConnection, "LIMIT_EXCEEDED_NUMBER_OF_ACTIVE_CONNECTION", ""},
    {LimitExceededNumberOfOpenConnectionInvitation, "LIMIT_EXCEEDED_NUMBER_OF_OPEN_CONNECTION_INVITATION", ""},
    {LimitExceededNumberOfProfileUpdatePerDay, "LIMIT_EXCEEDED_NUMBER_OF_PROFILE_UPDATE_PER_DAY", ""},
    {LimitExceededNumberOfProfileVisibilityUpdatePerDay, "LIMIT_EXCEEDED_NUMBER_OF_PROFILE_VISIBILITY_UPDATE_PER_DAY", ""},
    {LimitExceededNumberOfItemPerBusinessPlan, "LIMIT_EXCEEDED_NUMBER_OF_ITEM_PER_BUSINESS_PLAN", ""},
    {LimitExceededNumberOfAttachmentPerBusinessPlan, "LIMIT_EXCEEDED_NUMBER_OF_ATTACHMENT_PER_BUSINESS_PLAN", ""},
    {LimitExceededNumberOfBusinessPlanPerYear, "LIMIT_EXCEEDED_NUMBER_OF_BUSINESS_PLAN_PER_YEAR", ""},
  )

  class StartBusinessPlanAttachmentImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # **Required.**
    # The HTTPS URL of the file to attach. AWS Partner Central must be able
    # to download the file from this URL without credentials, for example
    # from a presigned Amazon S3 URL. Responses don't include this value.
    #
    # The file must be a PDF, Word (.docx), Excel (.xlsx), PowerPoint
    # (.pptx), PNG, JPEG, or CSV file, and it can be up to 25 MB. The file's
    # content, not its extension, determines its type. The file name of the
    # attachment is the last segment of the URL path.
    member file_url : ::String, "FileUrl", required: true

    # The ID of the business plan item that the attachment relates to. If
    # you don't provide it, the attachment relates to the whole plan.
    member plan_item_id : ::String, "PlanItemId"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", plan_identifier="
      @plan_identifier.inspect(io)
      io << ", file_url="
      io << "[REDACTED]"
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class StartBusinessPlanAttachmentImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan to attach the file to. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the attachment import task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the attachment import task. An import task has one of
    # the following statuses:
    #
    # - `IN_PROGRESS` - The file isn't attached yet.
    # - `SUCCEEDED` - The file passed the malware and file type checks and
    #   is attached.
    # - `FAILED` - AWS Partner Central rejected the file, couldn't read it,
    #   or couldn't finish checking it in time. `ErrorDetailList` gives each
    #   reason. To try again, start a new attachment import task.
    # - `CANCELED` - Attachment import tasks don't use this status.
    member status : (AWS::PartnerCentralAccount::BusinessPlanAttachmentImportTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanAttachmentImportTaskStatus, required: true

    # **Required.**
    # The file name of the attachment, taken from the last segment of the
    # `FileUrl` path.
    member file_name : ::String, "FileName", required: true

    # **Required.**
    # The date and time when the task started, in ISO 8601 format (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ID of the business plan item that the attachment relates to. The
    # response includes this field only if you provided one when you started
    # the task.
    member plan_item_id : ::String, "PlanItemId"

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reasons that the task failed. The response includes this field
    # only when `Status` is `FAILED`.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class StartBusinessPlanSubmissionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same parameters, the operation doesn't
    # make the change again and returns the result of the first request. If
    # you use the same token with different parameters, the operation
    # returns a `ConflictException`. If you use an AWS SDK and don't provide
    # a token, the SDK generates one.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartBusinessPlanSubmissionTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that the task submitted. The task's own ID
    # is `TaskId`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan. Tasks don't have
    # ARNs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the submission task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The status of the submission task, which is separate from the plan's
    # status. A submission task has one of the following statuses:
    #
    # - `IN_PROGRESS` - AWS is reviewing the plan.
    # - `SUCCEEDED` - AWS approved the plan, and the plan is `ACTIVE`.
    # - `FAILED` - AWS asked for changes, or AWS Partner Central couldn't
    #   process the submission. The plan is back in `DRAFT` status.
    # - `CANCELED` - `CancelBusinessPlanSubmissionTask` or
    #   `CancelBusinessPlan` canceled the submission.
    member status : (AWS::PartnerCentralAccount::BusinessPlanSubmissionTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanSubmissionTaskStatus, required: true

    # **Required.**
    # The date and time when the plan was submitted, in ISO 8601 format
    # (UTC).
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time when the task finished, in ISO 8601 format (UTC).
    # The response doesn't include this field while the task is
    # `IN_PROGRESS`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the task failed. The response includes this field only
    # when `Status` is `FAILED`. If the reason is `REWORK_NEEDED`, AWS asked
    # for changes: update the plan and submit it again. If the reason is
    # `INTERNAL_PROCESSING_ERROR`, AWS Partner Central couldn't process the
    # submission: submit the plan again.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::BusinessPlanErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class StartProfileUpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The details of the profile updates to be performed.
    member task_details : AWS::PartnerCentralAccount::TaskDetails, "TaskDetails", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartProfileUpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the started profile update task.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the partner account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the started profile update task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The details of the profile update task that was started.
    member task_details : AWS::PartnerCentralAccount::TaskDetails, "TaskDetails", required: true

    # **Required.**
    # The timestamp when the profile update task was started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the profile update task (in progress).
    member status : (AWS::PartnerCentralAccount::ProfileTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::ProfileTaskStatus, required: true

    # The timestamp when the profile update task ended (null for in-progress
    # tasks).
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of error details if any errors occurred during the profile
    # update task.
    member error_detail_list : ::Array(AWS::PartnerCentralAccount::ErrorDetail), "ErrorDetailList"

    define_shape_methods
  end

  class StartQualificationsAssociationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which to perform the qualifications association. Valid
    # values: `AWS`, `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Your partner identifier. You can provide either a partner ID (for
    # example, `partner-abc123`) or a partner ARN. You must own this
    # identifier.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The primary (acquiring) partner's profile and account identifier to
    # associate qualifications with. You must provide at least one of
    # `ProfileId` or `AccountId`. You cannot specify yourself as the primary
    # partner.
    member primary_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "PrimaryPartner", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartQualificationsAssociationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier echoed from the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies your partner
    # resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Your unique partner identifier in the AWS Partner Network.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the started qualifications association task,
    # in the format `pqatask-[a-z2-7]{13}`.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The current status of the qualifications association task. The initial
    # value is `IN_PROGRESS`.
    member status : (AWS::PartnerCentralAccount::QualificationsAssociationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::QualificationsAssociationTaskStatus, required: true

    # **Required.**
    # The resolved primary partner's profile and account identifiers,
    # including both `ProfileId` and `AccountId`.
    member primary_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "PrimaryPartner", required: true

    # **Required.**
    # The timestamp when the qualifications association task started, in ISO
    # 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartQualificationsDisassociationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which to perform the qualifications disassociation.
    # Valid values: `AWS`, `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Your partner identifier. You can provide either a partner ID (for
    # example, `partner-abc123`) or a partner ARN. You must own this
    # identifier.
    member identifier : ::String, "Identifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The primary partner's profile and account identifier that you are
    # currently associated with and will disassociate from. You must provide
    # at least one of `ProfileId` or `AccountId`. The specified partner must
    # match your current primary association.
    member associated_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "AssociatedPartner", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartQualificationsDisassociationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier echoed from the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies your partner
    # resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Your unique partner identifier in the AWS Partner Network.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the started qualifications disassociation
    # task, in the format `pqdtask-[a-z2-7]{13}`.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The current status of the qualifications disassociation task. The
    # initial value is `IN_PROGRESS`.
    member status : (AWS::PartnerCentralAccount::QualificationsDisassociationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::QualificationsDisassociationTaskStatus, required: true

    # **Required.**
    # The resolved primary partner's profile and account identifiers that
    # the task is disassociating qualifications from.
    member associated_partner : AWS::PartnerCentralAccount::QualificationsAssociationPartner, "AssociatedPartner", required: true

    # **Required.**
    # The timestamp when the qualifications disassociation task started, in
    # ISO 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This prevents duplicate verification
    # processes from being started accidentally.
    member client_token : ::String, "ClientToken"

    # The specific details required for the verification process, including
    # business information for business verification or personal information
    # for registrant verification.
    member verification_details : AWS::PartnerCentralAccount::VerificationDetails::Type, "VerificationDetails", converter: AWS::PartnerCentralAccount::VerificationDetails

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", verification_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of verification that was started based on the provided
    # verification details.
    member verification_type : (AWS::PartnerCentralAccount::VerificationType | ::String), "VerificationType", converter: AWS::PartnerCentralAccount::Converters::VerificationType, required: true

    # **Required.**
    # The initial status of the verification process after it has been
    # started. Typically this will be pending or in-progress.
    member verification_status : (AWS::PartnerCentralAccount::VerificationStatus | ::String), "VerificationStatus", converter: AWS::PartnerCentralAccount::Converters::VerificationStatus, required: true

    # **Required.**
    # Initial response details specific to the type of verification started,
    # which may include next steps or additional requirements.
    member verification_response_details : AWS::PartnerCentralAccount::VerificationResponseDetails::Type, "VerificationResponseDetails", converter: AWS::PartnerCentralAccount::VerificationResponseDetails, required: true

    # **Required.**
    # The timestamp when the verification process was successfully
    # initiated.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional information about the initial verification status,
    # including any immediate feedback about the submitted verification
    # details.
    member verification_status_reason : ::String, "VerificationStatusReason"

    # The timestamp when the verification process was completed. This field
    # is typically null for newly started verifications unless they complete
    # immediately.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " verification_type="
      @verification_type.inspect(io)
      io << ", verification_status="
      @verification_status.inspect(io)
      io << ", verification_response_details="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", verification_status_reason="
      @verification_status_reason.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ">"
    end
  end

  # A key-value pair used to associate metadata with AWS Partner Central
  # Account resources.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key name of the tag. Tag keys are case-sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value associated with the tag key. Tag values are case-sensitive.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tags to add or update for the specified resource.
    member tags : ::Array(AWS::PartnerCentralAccount::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains detailed information about a profile update task including the
  # changes to be made.
  class TaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated display name for the partner profile.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The updated description for the partner profile.
    member description : ::String, "Description", required: true

    # **Required.**
    # The updated website URL for the partner profile.
    member website_url : ::String, "WebsiteUrl", required: true

    # **Required.**
    # The updated logo URL for the partner profile.
    member logo_url : ::String, "LogoUrl", required: true

    # **Required.**
    # The updated primary solution type for the partner profile.
    member primary_solution_type : (AWS::PartnerCentralAccount::PrimarySolutionType | ::String), "PrimarySolutionType", converter: AWS::PartnerCentralAccount::Converters::PrimarySolutionType, required: true

    # **Required.**
    # The updated industry segments for the partner profile.
    member industry_segments : ::Array((AWS::PartnerCentralAccount::IndustrySegment | ::String)), "IndustrySegments", converter: ::JSON::ArrayConverter(AWS::PartnerCentralAccount::Converters::IndustrySegment), required: true

    # **Required.**
    # The updated translation source locale for the partner profile.
    member translation_source_locale : ::String, "TranslationSourceLocale", required: true

    # The updated localized content for the partner profile.
    member localized_contents : ::Array(AWS::PartnerCentralAccount::LocalizedContent), "LocalizedContents"

    # The ISO 3166 country and subdivision codes for the partner's
    # headquarters location. If you omit this field, the service retains the
    # existing headquarters value.
    member headquarters : AWS::PartnerCentralAccount::Headquarters, "Headquarters"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The service code associated with the throttling error.
    member service_code : ::String, "ServiceCode"

    # The quota code associated with the throttling error.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request was throttled due to too many requests being sent in a short
  # period of time. The client should implement exponential backoff and
  # retry the request.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag keys to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBusinessPlanItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member plan_identifier : ::String, "PlanIdentifier", required: true

    # The type of the item. You can create items of type `GOAL`, `KPI`,
    # `INITIATIVE`, and `ACTIVITY`. `PARTNERSHIP_GOAL` and `STRATEGIC_GOAL`
    # items come from business plans that AWS migrated to AWS Partner
    # Central. You can't create items of these types. Required when you
    # create an item. When you update an item, the value must match the
    # item's current type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType

    # **Required.**
    # The name that you give the item. Required when you create or update an
    # item of any type. When you update an item, the name that you provide
    # replaces the current name.
    member name : ::String, "Name", required: true

    # The progress status of the item. If you don't provide a status when
    # you create an item, the status is `NOT_STARTED`. You can use the
    # following statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus

    # The person in your organization who owns the item. If you don't
    # provide an owner when you create an item, the item has no owner. When
    # you update an item, the owner doesn't change if you don't provide one.
    member owner : ::String, "Owner"

    # The location of the item. Locations have four levels: `GLOBAL`, a
    # geographic region such as `NORTH_AMERICA`, a sub-region such as
    # `CANADA_SUB_REGION`, and a country, as an ISO 3166-1 alpha-2 code such
    # as `CA`. Each level contains the levels below it. The item's location
    # must be the same as, or within, the location of the plan and of the
    # item's parent initiative. For example, in a plan whose location is
    # `NORTH_AMERICA`, an item can use `NORTH_AMERICA`, `CANADA_SUB_REGION`,
    # or `CA`, but not `GLOBAL` or `EUROPE_NORTH`. If you don't provide a
    # location when you create an item, the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`. If an activity's stage is `MARKET`, its `Detail` must
    # follow the `MARKETING_ACTIVITY` entry of the plan's item schema.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The date and time when the item is due, in ISO 8601 format (UTC).
    # Applies only to initiatives and activities. After you set a due date,
    # you can change it but not remove it.
    member due_at : ::Time, "DueAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the initiative that contains the activity. The initiative
    # must be in the same plan. Required for activities and not allowed for
    # other item types.
    member parent_item_id : ::String, "ParentItemId"

    # The IDs of the goals and key performance indicators (KPIs) in the same
    # plan that the item contributes to. Applies only to initiatives and
    # activities. You can list up to 10 goals and 10 KPIs.
    #
    # When you update an item, the list that you provide replaces the
    # current list, and an empty list removes all contribution links. If you
    # send two updates to the same item at the same time, the update that
    # AWS Partner Central processes last takes effect.
    member contributes_to_item_ids : ::Array(::String), "ContributesToItemIds"

    # Keywords for the item, up to 20. When you update an item, the list
    # that you provide replaces the current list, and an empty list removes
    # all keywords.
    member keywords : ::Array(::String), "Keywords"

    # The content of the item, as a JSON document that follows the plan's
    # item schema. Its structure depends on the item's `Type` and, for an
    # activity, its `Stage`. To get the schema, call
    # `GetBusinessPlanItemSchema`. Required when you create an item.
    member detail : ::AWS::Document, "Detail"

    # **Required.**
    # The ID of the item to update.
    member plan_item_id : ::String, "PlanItemId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", plan_identifier="
      @plan_identifier.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ", contributes_to_item_ids="
      @contributes_to_item_ids.inspect(io)
      io << ", keywords="
      @keywords.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ">"
    end
  end

  class UpdateBusinessPlanItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan that contains the item.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan that contains the
    # item. Items don't have ARNs.
    member plan_arn : ::String, "PlanArn", required: true

    # **Required.**
    # The ID of the item.
    member plan_item_id : ::String, "PlanItemId", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The type of the item. An item has one of the following types:
    #
    # - `GOAL` - A revenue objective for the plan year, with a target.
    # - `KPI` - A key performance indicator (KPI) that measures one of the
    #   predefined business plan metrics.
    # - `INITIATIVE` - A program that you run during the plan year.
    # - `ACTIVITY` - A task in an initiative.
    # - `PARTNERSHIP_GOAL` - A partnership goal from a business plan that
    #   AWS migrated to AWS Partner Central. You can't create items of this
    #   type.
    # - `STRATEGIC_GOAL` - A strategic goal from a business plan that AWS
    #   migrated to AWS Partner Central. You can't create items of this
    #   type.
    member type_ : (AWS::PartnerCentralAccount::BusinessPlanItemType | ::String), "Type", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemType, required: true

    # **Required.**
    # The progress status of the item. An item has one of the following
    # statuses:
    #
    # - `NOT_STARTED` - Work on the item hasn't started.
    # - `ON_TRACK` - The item is on track.
    # - `AT_RISK` - The item is at risk.
    # - `DROPPED` - You stopped working on the item. You can change the
    #   status again later.
    # - `COMPLETED` - The item is complete.
    # - `MISSED` - The item didn't meet its target. Applies only to `GOAL`,
    #   `KPI`, `PARTNERSHIP_GOAL`, and `STRATEGIC_GOAL` items.
    # - `NOT_COMPLETE` - The item wasn't completed. Applies only to
    #   `INITIATIVE` and `ACTIVITY` items.
    #
    # You set `Status`. For goals and key performance indicators (KPIs), AWS
    # Partner Central also reports whether the item met its target in
    # `CompletionStatus`.
    member status : (AWS::PartnerCentralAccount::BusinessPlanItemStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStatus, required: true

    # **Required.**
    # The content of the item, as a JSON document that follows the plan's
    # item schema. Its structure depends on the item's `Type` and, for an
    # activity, its `Stage`.
    member detail : ::AWS::Document, "Detail", required: true

    # **Required.**
    # The date and time when the item was created, in ISO 8601 format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the item was last updated, in ISO 8601 format
    # (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    member name : ::String, "Name"

    # The person in your organization who owns the item. The response
    # doesn't include this field if the item has no owner.
    member owner : ::String, "Owner"

    # Indicates whether a goal or key performance indicator (KPI) met its
    # target: `COMPLETED` or `DID_NOT_MEET`. AWS Partner Central sets this
    # value from the item's results, and you can't change it. The response
    # doesn't include this field for other item types, or until the outcome
    # is known.
    member completion_status : (AWS::PartnerCentralAccount::CompletionStatus | ::String), "CompletionStatus", converter: AWS::PartnerCentralAccount::Converters::CompletionStatus

    # The stage that the item belongs to: `BUILD`, `MARKET`, `SELL`, or
    # `ONBOARD`.
    member stage : (AWS::PartnerCentralAccount::BusinessPlanItemStage | ::String), "Stage", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanItemStage

    # The date and time when the initiative or activity is due, in ISO 8601
    # format (UTC). The response doesn't include this field for other item
    # types, or if no due date is set.
    member due_at : ::Time, "DueAt", converter: AWS::JSON::DateTimeStringConverter

    # The location of the item. If the response doesn't include this field,
    # the item has the plan's location.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # For an activity, the ID of the initiative that contains it. The
    # response doesn't include this field for other item types.
    member parent_item_id : ::String, "ParentItemId"

    # For an initiative or activity, the IDs of the goals and key
    # performance indicators (KPIs) that it contributes to. The response
    # doesn't include this field for other item types, or if the item has no
    # contribution links.
    #
    # To get the types and names of these items, call
    # `ListBusinessPlanItems` with `ContributionByItemId` set to this item's
    # ID.
    member contributes_to_item_ids : ::Array(::String), "ContributesToItemIds"

    # The keywords of the item.
    member keywords : ::Array(::String), "Keywords"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_id="
      @plan_id.inspect(io)
      io << ", plan_arn="
      @plan_arn.inspect(io)
      io << ", plan_item_id="
      @plan_item_id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", completion_status="
      @completion_status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", parent_item_id="
      @parent_item_id.inspect(io)
      io << ", contributes_to_item_ids="
      @contributes_to_item_ids.inspect(io)
      io << ", keywords="
      @keywords.inspect(io)
      io << ">"
    end
  end

  class UpdateBusinessPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog of the business plan. Use one of the following values:
    #
    # - `AWS` - For production.
    # - `Sandbox` - For testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The business plan. Specify one of the following:
    #
    # - The plan ID, for example `bp-a1b2c3d4e5f6g`.
    # - The plan's Amazon Resource Name (ARN). Its catalog must match
    #   `Catalog`.
    member identifier : ::String, "Identifier", required: true

    # The new name of the business plan. It must be unique among your
    # business plans in the catalog.
    member name : ::String, "Name"

    # The new end date of the business plan. It must be in the same UTC
    # calendar year as the current end date.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The new location of the business plan. It must be the same as, or
    # contain, the location of every item in the plan. For example, if an
    # item's location is `CANADA_SUB_REGION`, the plan's location must be
    # `CANADA_SUB_REGION`, `NORTH_AMERICA`, or `GLOBAL`.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation

    # The new narrative of the business plan, as Markdown text. It replaces
    # the current narrative.
    member analysis_document : ::String, "AnalysisDocument"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBusinessPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the business plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the business plan.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog of the business plan: `AWS` for production or `Sandbox`
    # for testing.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The name of the business plan.
    member name : ::String, "Name", required: true

    # **Required.**
    # The end date of the business plan. Its UTC calendar year is the plan
    # year.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The location that the business plan covers. Locations have four
    # levels: `GLOBAL`, a geographic region such as `NORTH_AMERICA`, a
    # sub-region such as `CANADA_SUB_REGION`, and a country, as an ISO
    # 3166-1 alpha-2 code such as `CA`. Each level contains the levels below
    # it.
    member location : (AWS::PartnerCentralAccount::BusinessPlanLocation | ::String), "Location", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanLocation, required: true

    # **Required.**
    # The narrative of the business plan, as Markdown text.
    member analysis_document : ::String, "AnalysisDocument", required: true

    # **Required.**
    # The status of the business plan. A plan has one of the following
    # statuses:
    #
    # - `DRAFT` - A new plan, or a plan that AWS asked you to change.
    # - `IN_REVIEW` - You submitted the plan, and AWS is reviewing it.
    # - `ACTIVE` - AWS approved the plan.
    # - `CANCELED` - You or AWS canceled the plan. This status is final.
    # - `COMPLETED` - The plan's end date passed while the plan was
    #   `ACTIVE`. This status is final.
    member status : (AWS::PartnerCentralAccount::BusinessPlanStatus | ::String), "Status", converter: AWS::PartnerCentralAccount::Converters::BusinessPlanStatus, required: true

    # **Required.**
    # The date and time when the business plan was created, in ISO 8601
    # format (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the business plan was last updated, in ISO 8601
    # format (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", analysis_document="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class UpdateConnectionPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The revision number of the connection preferences for optimistic
    # locking.
    member revision : ::Int64, "Revision", required: true

    # **Required.**
    # The access type setting for connections (e.g., open, restricted,
    # invitation-only).
    member access_type : (AWS::PartnerCentralAccount::AccessType | ::String), "AccessType", converter: AWS::PartnerCentralAccount::Converters::AccessType, required: true

    # The updated list of participant identifiers to exclude from
    # connections.
    member excluded_participant_identifiers : ::Array(::String), "ExcludedParticipantIdentifiers"

    define_shape_methods
  end

  class UpdateConnectionPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the partner account.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated connection preferences.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The updated access type setting for connections.
    member access_type : (AWS::PartnerCentralAccount::AccessType | ::String), "AccessType", converter: AWS::PartnerCentralAccount::Converters::AccessType, required: true

    # **Required.**
    # The timestamp when the connection preferences were last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The updated revision number of the connection preferences.
    member revision : ::Int64, "Revision", required: true

    # A list of participant IDs that are excluded from connection requests
    # or interactions.
    member excluded_participant_ids : ::Array(::String), "ExcludedParticipantIds"

    define_shape_methods
  end

  # Contains information about a validation error, which can be either a
  # field-level or business rule validation error.
  module ValidationError
    module Readers
      define_variant_readers(
        {as_field_validation_error, Variants::FieldValidationError, AWS::PartnerCentralAccount::FieldValidationError},
        {as_business_validation_error, Variants::BusinessValidationError, AWS::PartnerCentralAccount::BusinessValidationError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about a field-level validation error, if applicable.
      class FieldValidationError
        getter value : AWS::PartnerCentralAccount::FieldValidationError

        def initialize(@value : AWS::PartnerCentralAccount::FieldValidationError)
        end

        include Readers
        override_variant_reader(as_field_validation_error, AWS::PartnerCentralAccount::FieldValidationError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::FieldValidationError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a business rule validation error, if applicable.
      class BusinessValidationError
        getter value : AWS::PartnerCentralAccount::BusinessValidationError

        def initialize(@value : AWS::PartnerCentralAccount::BusinessValidationError)
        end

        include Readers
        override_variant_reader(as_business_validation_error, AWS::PartnerCentralAccount::BusinessValidationError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::BusinessValidationError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldValidationError | Variants::BusinessValidationError | Unknown

    define_variant_factories(
      {field_validation_error, FieldValidationError, AWS::PartnerCentralAccount::FieldValidationError},
      {business_validation_error, BusinessValidationError, AWS::PartnerCentralAccount::BusinessValidationError},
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
                 when "FieldValidationError"    then Variants::FieldValidationError.new(pull)
                 when "BusinessValidationError" then Variants::BusinessValidationError.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ValidationError",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ValidationError",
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
              in Variants::FieldValidationError    then "FieldValidationError"
              in Variants::BusinessValidationError then "BusinessValidationError"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralAccount::ValidationError::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralAccount::ValidationError.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralAccount::ValidationError.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralAccount::ValidationError.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralAccount::ValidationError.to_json(__v, json) } }
        end
      end
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::PartnerCentralAccount::ValidationExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralAccount::Converters::ValidationExceptionReason

    # A list of detailed validation errors that occurred during request
    # processing.
    member error_details : ::Array(AWS::PartnerCentralAccount::ValidationError::Type), "ErrorDetails", converter: AWS::PartnerCentralAccount::ValidationError::JSONArrayConverter

    define_shape_methods
  end

  # The request failed validation. One or more input parameters are invalid,
  # missing, or do not meet the required format or constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::ValidationExceptionReason, ValidationExceptionReason,
    {RequestValidationFailed, "REQUEST_VALIDATION_FAILED", ""},
    {BusinessValidationFailed, "BUSINESS_VALIDATION_FAILED", ""},
  )

  # A union structure containing the specific details required for different
  # types of verification processes supported by AWS Partner Central.
  module VerificationDetails
    module Readers
      define_variant_readers(
        {as_business_verification_details, Variants::BusinessVerificationDetails, AWS::PartnerCentralAccount::BusinessVerificationDetails},
        {as_registrant_verification_details, Variants::RegistrantVerificationDetails, AWS::PartnerCentralAccount::RegistrantVerificationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The business verification details to be used when starting a business
      # verification process.
      class BusinessVerificationDetails
        getter value : AWS::PartnerCentralAccount::BusinessVerificationDetails

        def initialize(@value : AWS::PartnerCentralAccount::BusinessVerificationDetails)
        end

        include Readers
        override_variant_reader(as_business_verification_details, AWS::PartnerCentralAccount::BusinessVerificationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::BusinessVerificationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The registrant verification details to be used when starting an
      # individual identity verification process.
      class RegistrantVerificationDetails
        getter value : AWS::PartnerCentralAccount::RegistrantVerificationDetails

        def initialize(@value : AWS::PartnerCentralAccount::RegistrantVerificationDetails)
        end

        include Readers
        override_variant_reader(as_registrant_verification_details, AWS::PartnerCentralAccount::RegistrantVerificationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::RegistrantVerificationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BusinessVerificationDetails | Variants::RegistrantVerificationDetails | Unknown

    define_variant_factories(
      {business_verification_details, BusinessVerificationDetails, AWS::PartnerCentralAccount::BusinessVerificationDetails},
      {registrant_verification_details, RegistrantVerificationDetails, AWS::PartnerCentralAccount::RegistrantVerificationDetails},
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
                 when "BusinessVerificationDetails"   then Variants::BusinessVerificationDetails.new(pull)
                 when "RegistrantVerificationDetails" then Variants::RegistrantVerificationDetails.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VerificationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VerificationDetails",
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
              in Variants::BusinessVerificationDetails   then "BusinessVerificationDetails"
              in Variants::RegistrantVerificationDetails then "RegistrantVerificationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralAccount::VerificationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralAccount::VerificationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralAccount::VerificationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralAccount::VerificationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralAccount::VerificationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # A union structure containing the response details specific to different
  # types of verification processes, providing type-specific information and
  # results.
  module VerificationResponseDetails
    module Readers
      define_variant_readers(
        {as_business_verification_response, Variants::BusinessVerificationResponse, AWS::PartnerCentralAccount::BusinessVerificationResponse},
        {as_registrant_verification_response, Variants::RegistrantVerificationResponse, AWS::PartnerCentralAccount::RegistrantVerificationResponse},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The response details from a business verification process, including
      # verification results and any additional business information
      # discovered.
      class BusinessVerificationResponse
        getter value : AWS::PartnerCentralAccount::BusinessVerificationResponse

        def initialize(@value : AWS::PartnerCentralAccount::BusinessVerificationResponse)
        end

        include Readers
        override_variant_reader(as_business_verification_response, AWS::PartnerCentralAccount::BusinessVerificationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::BusinessVerificationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The response details from a registrant verification process, including
      # verification results and any additional steps required for identity
      # confirmation.
      class RegistrantVerificationResponse
        getter value : AWS::PartnerCentralAccount::RegistrantVerificationResponse

        def initialize(@value : AWS::PartnerCentralAccount::RegistrantVerificationResponse)
        end

        include Readers
        override_variant_reader(as_registrant_verification_response, AWS::PartnerCentralAccount::RegistrantVerificationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralAccount::RegistrantVerificationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BusinessVerificationResponse | Variants::RegistrantVerificationResponse | Unknown

    define_variant_factories(
      {business_verification_response, BusinessVerificationResponse, AWS::PartnerCentralAccount::BusinessVerificationResponse},
      {registrant_verification_response, RegistrantVerificationResponse, AWS::PartnerCentralAccount::RegistrantVerificationResponse},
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
                 when "BusinessVerificationResponse"   then Variants::BusinessVerificationResponse.new(pull)
                 when "RegistrantVerificationResponse" then Variants::RegistrantVerificationResponse.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VerificationResponseDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VerificationResponseDetails",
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
              in Variants::BusinessVerificationResponse   then "BusinessVerificationResponse"
              in Variants::RegistrantVerificationResponse then "RegistrantVerificationResponse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralAccount::VerificationResponseDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralAccount::VerificationResponseDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralAccount::VerificationResponseDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralAccount::VerificationResponseDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralAccount::VerificationResponseDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::VerificationStatus, VerificationStatus,
    {PendingCustomerAction, "PENDING_CUSTOMER_ACTION", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Rejected, "REJECTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAccount::VerificationType, VerificationType,
    {BusinessVerification, "BUSINESS_VERIFICATION", ""},
    {RegistrantVerification, "REGISTRANT_VERIFICATION", ""},
  )
end
