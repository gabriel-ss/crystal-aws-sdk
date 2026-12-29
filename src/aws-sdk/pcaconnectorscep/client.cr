require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PcaConnectorScep
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "pca-connector-scep", sdk_id: "Pca Connector Scep")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHALLENGE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECHALLENGE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHALLENGEMETADATA   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCHALLENGEMETADATA  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECHALLENGE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECHALLENGE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHALLENGEMETADATA  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHALLENGEMETADATA = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHALLENGEPASSWORD   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCHALLENGEPASSWORD  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTOR        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONNECTOR       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTOR           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONNECTOR          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTOR        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONNECTOR       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTORS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONNECTORS        = ::Set(::String){"ThrottlingException"}
    # Retrieves the tags associated with the specified resource. Tags are
    # key-value pairs that you can use to categorize and manage your
    # resources, for purposes like billing. For example, you might set the
    # tag key to "customer" and the value to the customer name or ID. You
    # can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PcaConnectorScep::ListTagsForResourceRequest, ::AWS::PcaConnectorScep::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds one or more tags to your resource.
    rest_operation tag_resource, "TagResource", ::AWS::PcaConnectorScep::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from your resource.
    rest_operation untag_resource, "UntagResource", ::AWS::PcaConnectorScep::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # For general-purpose connectors. Creates a *challenge password* for the
    # specified connector. The SCEP protocol uses a challenge password to
    # authenticate a request before issuing a certificate from a certificate
    # authority (CA). Your SCEP clients include the challenge password as
    # part of their certificate request to Connector for SCEP. To retrieve
    # the connector Amazon Resource Names (ARNs) for the connectors in your
    # account, call
    # [ListConnectors](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_ListConnectors.html).
    #
    # To create additional challenge passwords for the connector, call
    # `CreateChallenge` again. We recommend frequently rotating your
    # challenge passwords.
    rest_operation create_challenge, "CreateChallenge", ::AWS::PcaConnectorScep::CreateChallengeRequest, ::AWS::PcaConnectorScep::CreateChallengeResponse, "POST", "/challenges",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATECHALLENGE, throttling_error_codes: THROTTLING_ERRORS_CREATECHALLENGE},
      idempotency_token: true

    # Retrieves the metadata for the specified
    # [Challenge](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_Challenge.html).
    rest_operation get_challenge_metadata, "GetChallengeMetadata", ::AWS::PcaConnectorScep::GetChallengeMetadataRequest, ::AWS::PcaConnectorScep::GetChallengeMetadataResponse, "GET", "/challengeMetadata/{ChallengeArn}", path_shape: "GetChallengeMetadataRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCHALLENGEMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETCHALLENGEMETADATA}

    # Deletes the specified
    # [Challenge](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_Challenge.html).
    rest_operation delete_challenge, "DeleteChallenge", ::AWS::PcaConnectorScep::DeleteChallengeRequest, nil, "DELETE", "/challenges/{ChallengeArn}", return_type: Nil, path_shape: "DeleteChallengeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECHALLENGE, throttling_error_codes: THROTTLING_ERRORS_DELETECHALLENGE}

    # Retrieves the challenge metadata for the specified ARN.
    rest_operation list_challenge_metadata, "ListChallengeMetadata", ::AWS::PcaConnectorScep::ListChallengeMetadataRequest, ::AWS::PcaConnectorScep::ListChallengeMetadataResponse, "GET", "/challengeMetadata",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHALLENGEMETADATA, throttling_error_codes: THROTTLING_ERRORS_LISTCHALLENGEMETADATA}

    # Retrieves the challenge password for the specified
    # [Challenge](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_Challenge.html).
    rest_operation get_challenge_password, "GetChallengePassword", ::AWS::PcaConnectorScep::GetChallengePasswordRequest, ::AWS::PcaConnectorScep::GetChallengePasswordResponse, "GET", "/challengePasswords/{ChallengeArn}", path_shape: "GetChallengePasswordRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCHALLENGEPASSWORD, throttling_error_codes: THROTTLING_ERRORS_GETCHALLENGEPASSWORD}

    # Creates a SCEP connector. A SCEP connector links Amazon Web Services
    # Private Certificate Authority to your SCEP-compatible devices and
    # mobile device management (MDM) systems. Before you create a connector,
    # you must complete a set of prerequisites, including creation of a
    # private certificate authority (CA) to use with this connector. For
    # more information, see [Connector for SCEP
    # prerequisites](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-prerequisites.html).
    rest_operation create_connector, "CreateConnector", ::AWS::PcaConnectorScep::CreateConnectorRequest, ::AWS::PcaConnectorScep::CreateConnectorResponse, "POST", "/connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_CREATECONNECTOR},
      idempotency_token: true

    # Retrieves details about the specified
    # [Connector](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_Connector.html).
    # Calling this action returns important details about the connector,
    # such as the public SCEP URL where your clients can request
    # certificates.
    rest_operation get_connector, "GetConnector", ::AWS::PcaConnectorScep::GetConnectorRequest, ::AWS::PcaConnectorScep::GetConnectorResponse, "GET", "/connectors/{ConnectorArn}", path_shape: "GetConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_GETCONNECTOR}

    # Deletes the specified
    # [Connector](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_Connector.html).
    # This operation also deletes any challenges associated with the
    # connector.
    rest_operation delete_connector, "DeleteConnector", ::AWS::PcaConnectorScep::DeleteConnectorRequest, nil, "DELETE", "/connectors/{ConnectorArn}", return_type: Nil, path_shape: "DeleteConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_DELETECONNECTOR}

    # Lists the connectors belonging to your Amazon Web Services account.
    rest_operation list_connectors, "ListConnectors", ::AWS::PcaConnectorScep::ListConnectorsRequest, ::AWS::PcaConnectorScep::ListConnectorsResponse, "GET", "/connectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTCONNECTORS}

    def list_challenge_metadata_pages(input : ListChallengeMetadataRequest) : ::Iterator(ListChallengeMetadataResponse)
      Paginators::ListChallengeMetadata.new(self, input)
    end

    define_kwargs_overload(:list_challenge_metadata_pages, ListChallengeMetadataRequest, ::Iterator(ListChallengeMetadataResponse))

    def list_challenge_metadata_each_item(input : ListChallengeMetadataRequest) : ::Iterator(ChallengeMetadataSummary)
      list_challenge_metadata_pages(input).flat_map do |page|
        page.challenges || ::Array(ChallengeMetadataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_challenge_metadata_each_item, ListChallengeMetadataRequest, ::Iterator(ChallengeMetadataSummary))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ConnectorSummary)
      list_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ConnectorSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_challenge, input: CreateChallengeRequest, output: CreateChallengeResponse, kind: :request},
      {name: :get_challenge_metadata, input: GetChallengeMetadataRequest, output: GetChallengeMetadataResponse, kind: :request},
      {name: :delete_challenge, input: DeleteChallengeRequest, output: Nil, kind: :request},
      {name: :list_challenge_metadata, input: ListChallengeMetadataRequest, output: ListChallengeMetadataResponse, kind: :request},
      {name: :get_challenge_password, input: GetChallengePasswordRequest, output: GetChallengePasswordResponse, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :get_connector, input: GetConnectorRequest, output: GetConnectorResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: Nil, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
    }
  end
end
