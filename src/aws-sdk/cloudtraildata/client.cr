require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudTrailData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("cloudtrail-data", config, sdk_id: "CloudTrail Data")
    end

    # Ingests your application events into CloudTrail Lake. A required
    # parameter, `auditEvents`, accepts the JSON records (also called
    # *payload*) of events that you want CloudTrail to ingest. You can add
    # up to 100 of these events (or up to 1 MB) per `PutAuditEvents`
    # request.
    rest_operation put_audit_events, "PutAuditEvents", ::AWS::CloudTrailData::PutAuditEventsRequest, ::AWS::CloudTrailData::PutAuditEventsResponse, "POST", "/PutAuditEvents",
      body: input.to_json, content_type: "application/json",
      errors: [ChannelInsufficientPermission, ChannelNotFound, ChannelUnsupportedSchema, DuplicatedAuditEventId, InvalidChannelARN, UnsupportedOperationException]

    OPERATIONS = {
      {name: :put_audit_events, input: PutAuditEventsRequest, output: PutAuditEventsResponse, kind: :request},
    }
  end
end
