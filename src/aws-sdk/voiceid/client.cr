require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::VoiceID
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("VoiceID", "voiceid", "1.0", config, sdk_id: "Voice ID")
    end

    # Associates the fraudsters with the watchlist specified in the same
    # domain.
    json_operation associate_fraudster, "AssociateFraudster", ::AWS::VoiceID::AssociateFraudsterRequest, ::AWS::VoiceID::AssociateFraudsterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a watchlist that fraudsters can be a part of.
    json_operation create_watchlist, "CreateWatchlist", ::AWS::VoiceID::CreateWatchlistRequest, ::AWS::VoiceID::CreateWatchlistResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes the specified fraudster from Voice ID. This action
    # disassociates the fraudster from any watchlists it is a part of.
    json_operation delete_fraudster, "DeleteFraudster", ::AWS::VoiceID::DeleteFraudsterRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified speaker from Voice ID.
    json_operation delete_speaker, "DeleteSpeaker", ::AWS::VoiceID::DeleteSpeakerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified watchlist from Voice ID. This API throws an
    # exception when there are fraudsters in the watchlist that you are
    # trying to delete. You must delete the fraudsters, and then delete the
    # watchlist. Every domain has a default watchlist which cannot be
    # deleted.
    json_operation delete_watchlist, "DeleteWatchlist", ::AWS::VoiceID::DeleteWatchlistRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the specified fraudster.
    json_operation describe_fraudster, "DescribeFraudster", ::AWS::VoiceID::DescribeFraudsterRequest, ::AWS::VoiceID::DescribeFraudsterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the specified fraudster registration job.
    json_operation describe_fraudster_registration_job, "DescribeFraudsterRegistrationJob", ::AWS::VoiceID::DescribeFraudsterRegistrationJobRequest, ::AWS::VoiceID::DescribeFraudsterRegistrationJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the specified speaker.
    json_operation describe_speaker, "DescribeSpeaker", ::AWS::VoiceID::DescribeSpeakerRequest, ::AWS::VoiceID::DescribeSpeakerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the specified speaker enrollment job.
    json_operation describe_speaker_enrollment_job, "DescribeSpeakerEnrollmentJob", ::AWS::VoiceID::DescribeSpeakerEnrollmentJobRequest, ::AWS::VoiceID::DescribeSpeakerEnrollmentJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the specified watchlist.
    json_operation describe_watchlist, "DescribeWatchlist", ::AWS::VoiceID::DescribeWatchlistRequest, ::AWS::VoiceID::DescribeWatchlistResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Disassociates the fraudsters from the watchlist specified. Voice ID
    # always expects a fraudster to be a part of at least one watchlist. If
    # you try to disassociate a fraudster from its only watchlist, a
    # `ValidationException` is thrown.
    json_operation disassociate_fraudster, "DisassociateFraudster", ::AWS::VoiceID::DisassociateFraudsterRequest, ::AWS::VoiceID::DisassociateFraudsterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Evaluates a specified session based on audio data accumulated during a
    # streaming Amazon Connect Voice ID call.
    json_operation evaluate_session, "EvaluateSession", ::AWS::VoiceID::EvaluateSessionRequest, ::AWS::VoiceID::EvaluateSessionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all the fraudster registration jobs in the domain with the given
    # `JobStatus`. If `JobStatus` is not provided, this lists all fraudster
    # registration jobs in the given domain.
    json_operation list_fraudster_registration_jobs, "ListFraudsterRegistrationJobs", ::AWS::VoiceID::ListFraudsterRegistrationJobsRequest, ::AWS::VoiceID::ListFraudsterRegistrationJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all fraudsters in a specified watchlist or domain.
    json_operation list_fraudsters, "ListFraudsters", ::AWS::VoiceID::ListFraudstersRequest, ::AWS::VoiceID::ListFraudstersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the speaker enrollment jobs in the domain with the specified
    # `JobStatus`. If `JobStatus` is not provided, this lists all jobs with
    # all possible speaker enrollment job statuses.
    json_operation list_speaker_enrollment_jobs, "ListSpeakerEnrollmentJobs", ::AWS::VoiceID::ListSpeakerEnrollmentJobsRequest, ::AWS::VoiceID::ListSpeakerEnrollmentJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all speakers in a specified domain.
    json_operation list_speakers, "ListSpeakers", ::AWS::VoiceID::ListSpeakersRequest, ::AWS::VoiceID::ListSpeakersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all tags associated with a specified Voice ID resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::VoiceID::ListTagsForResourceRequest, ::AWS::VoiceID::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all watchlists in a specified domain.
    json_operation list_watchlists, "ListWatchlists", ::AWS::VoiceID::ListWatchlistsRequest, ::AWS::VoiceID::ListWatchlistsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Opts out a speaker from Voice ID. A speaker can be opted out
    # regardless of whether or not they already exist in Voice ID. If they
    # don't yet exist, a new speaker is created in an opted out state. If
    # they already exist, their existing status is overridden and they are
    # opted out. Enrollment and evaluation authentication requests are
    # rejected for opted out speakers, and opted out speakers have no voice
    # embeddings stored in Voice ID.
    json_operation opt_out_speaker, "OptOutSpeaker", ::AWS::VoiceID::OptOutSpeakerRequest, ::AWS::VoiceID::OptOutSpeakerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a new batch fraudster registration job using provided details.
    json_operation start_fraudster_registration_job, "StartFraudsterRegistrationJob", ::AWS::VoiceID::StartFraudsterRegistrationJobRequest, ::AWS::VoiceID::StartFraudsterRegistrationJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Starts a new batch speaker enrollment job using specified details.
    json_operation start_speaker_enrollment_job, "StartSpeakerEnrollmentJob", ::AWS::VoiceID::StartSpeakerEnrollmentJobRequest, ::AWS::VoiceID::StartSpeakerEnrollmentJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Tags a Voice ID resource with the provided list of tags.
    json_operation tag_resource, "TagResource", ::AWS::VoiceID::TagResourceRequest, ::AWS::VoiceID::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes specified tags from a specified Amazon Connect Voice ID
    # resource.
    json_operation untag_resource, "UntagResource", ::AWS::VoiceID::UntagResourceRequest, ::AWS::VoiceID::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the specified watchlist. Every domain has a default watchlist
    # which cannot be updated.
    json_operation update_watchlist, "UpdateWatchlist", ::AWS::VoiceID::UpdateWatchlistRequest, ::AWS::VoiceID::UpdateWatchlistResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a domain that contains all Amazon Connect Voice ID data, such
    # as speakers, fraudsters, customer audio, and voiceprints. Every domain
    # is created with a default watchlist that fraudsters can be a part of.
    json_operation create_domain, "CreateDomain", ::AWS::VoiceID::CreateDomainRequest, ::AWS::VoiceID::CreateDomainResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Describes the specified domain.
    json_operation describe_domain, "DescribeDomain", ::AWS::VoiceID::DescribeDomainRequest, ::AWS::VoiceID::DescribeDomainResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the specified domain. This API has clobber behavior, and
    # clears and replaces all attributes. If an optional field, such as
    # 'Description' is not provided, it is removed from the domain.
    json_operation update_domain, "UpdateDomain", ::AWS::VoiceID::UpdateDomainRequest, ::AWS::VoiceID::UpdateDomainResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the specified domain from Voice ID.
    json_operation delete_domain, "DeleteDomain", ::AWS::VoiceID::DeleteDomainRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the domains in the Amazon Web Services account.
    json_operation list_domains, "ListDomains", ::AWS::VoiceID::ListDomainsRequest, ::AWS::VoiceID::ListDomainsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_fraudster_registration_jobs_pages(input : ListFraudsterRegistrationJobsRequest) : ::Iterator(ListFraudsterRegistrationJobsResponse)
      Paginators::ListFraudsterRegistrationJobs.new(self, input)
    end

    define_kwargs_overload(:list_fraudster_registration_jobs_pages, ListFraudsterRegistrationJobsRequest, ::Iterator(ListFraudsterRegistrationJobsResponse))

    def list_fraudster_registration_jobs_each_item(input : ListFraudsterRegistrationJobsRequest) : ::Iterator(FraudsterRegistrationJobSummary)
      list_fraudster_registration_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(FraudsterRegistrationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fraudster_registration_jobs_each_item, ListFraudsterRegistrationJobsRequest, ::Iterator(FraudsterRegistrationJobSummary))

    def list_fraudsters_pages(input : ListFraudstersRequest) : ::Iterator(ListFraudstersResponse)
      Paginators::ListFraudsters.new(self, input)
    end

    define_kwargs_overload(:list_fraudsters_pages, ListFraudstersRequest, ::Iterator(ListFraudstersResponse))

    def list_fraudsters_each_item(input : ListFraudstersRequest) : ::Iterator(FraudsterSummary)
      list_fraudsters_pages(input).flat_map do |page|
        page.fraudster_summaries || ::Array(FraudsterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fraudsters_each_item, ListFraudstersRequest, ::Iterator(FraudsterSummary))

    def list_speaker_enrollment_jobs_pages(input : ListSpeakerEnrollmentJobsRequest) : ::Iterator(ListSpeakerEnrollmentJobsResponse)
      Paginators::ListSpeakerEnrollmentJobs.new(self, input)
    end

    define_kwargs_overload(:list_speaker_enrollment_jobs_pages, ListSpeakerEnrollmentJobsRequest, ::Iterator(ListSpeakerEnrollmentJobsResponse))

    def list_speaker_enrollment_jobs_each_item(input : ListSpeakerEnrollmentJobsRequest) : ::Iterator(SpeakerEnrollmentJobSummary)
      list_speaker_enrollment_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(SpeakerEnrollmentJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_speaker_enrollment_jobs_each_item, ListSpeakerEnrollmentJobsRequest, ::Iterator(SpeakerEnrollmentJobSummary))

    def list_speakers_pages(input : ListSpeakersRequest) : ::Iterator(ListSpeakersResponse)
      Paginators::ListSpeakers.new(self, input)
    end

    define_kwargs_overload(:list_speakers_pages, ListSpeakersRequest, ::Iterator(ListSpeakersResponse))

    def list_speakers_each_item(input : ListSpeakersRequest) : ::Iterator(SpeakerSummary)
      list_speakers_pages(input).flat_map do |page|
        page.speaker_summaries || ::Array(SpeakerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_speakers_each_item, ListSpeakersRequest, ::Iterator(SpeakerSummary))

    def list_watchlists_pages(input : ListWatchlistsRequest) : ::Iterator(ListWatchlistsResponse)
      Paginators::ListWatchlists.new(self, input)
    end

    define_kwargs_overload(:list_watchlists_pages, ListWatchlistsRequest, ::Iterator(ListWatchlistsResponse))

    def list_watchlists_each_item(input : ListWatchlistsRequest) : ::Iterator(WatchlistSummary)
      list_watchlists_pages(input).flat_map do |page|
        page.watchlist_summaries || ::Array(WatchlistSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_watchlists_each_item, ListWatchlistsRequest, ::Iterator(WatchlistSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domain_summaries || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))
    OPERATIONS = {
      {name: :associate_fraudster, input: AssociateFraudsterRequest, output: AssociateFraudsterResponse, kind: :request},
      {name: :create_watchlist, input: CreateWatchlistRequest, output: CreateWatchlistResponse, kind: :request},
      {name: :delete_fraudster, input: DeleteFraudsterRequest, output: Nil, kind: :request},
      {name: :delete_speaker, input: DeleteSpeakerRequest, output: Nil, kind: :request},
      {name: :delete_watchlist, input: DeleteWatchlistRequest, output: Nil, kind: :request},
      {name: :describe_fraudster, input: DescribeFraudsterRequest, output: DescribeFraudsterResponse, kind: :request},
      {name: :describe_fraudster_registration_job, input: DescribeFraudsterRegistrationJobRequest, output: DescribeFraudsterRegistrationJobResponse, kind: :request},
      {name: :describe_speaker, input: DescribeSpeakerRequest, output: DescribeSpeakerResponse, kind: :request},
      {name: :describe_speaker_enrollment_job, input: DescribeSpeakerEnrollmentJobRequest, output: DescribeSpeakerEnrollmentJobResponse, kind: :request},
      {name: :describe_watchlist, input: DescribeWatchlistRequest, output: DescribeWatchlistResponse, kind: :request},
      {name: :disassociate_fraudster, input: DisassociateFraudsterRequest, output: DisassociateFraudsterResponse, kind: :request},
      {name: :evaluate_session, input: EvaluateSessionRequest, output: EvaluateSessionResponse, kind: :request},
      {name: :list_fraudster_registration_jobs, input: ListFraudsterRegistrationJobsRequest, output: ListFraudsterRegistrationJobsResponse, kind: :request},
      {name: :list_fraudsters, input: ListFraudstersRequest, output: ListFraudstersResponse, kind: :request},
      {name: :list_speaker_enrollment_jobs, input: ListSpeakerEnrollmentJobsRequest, output: ListSpeakerEnrollmentJobsResponse, kind: :request},
      {name: :list_speakers, input: ListSpeakersRequest, output: ListSpeakersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_watchlists, input: ListWatchlistsRequest, output: ListWatchlistsResponse, kind: :request},
      {name: :opt_out_speaker, input: OptOutSpeakerRequest, output: OptOutSpeakerResponse, kind: :request},
      {name: :start_fraudster_registration_job, input: StartFraudsterRegistrationJobRequest, output: StartFraudsterRegistrationJobResponse, kind: :request},
      {name: :start_speaker_enrollment_job, input: StartSpeakerEnrollmentJobRequest, output: StartSpeakerEnrollmentJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_watchlist, input: UpdateWatchlistRequest, output: UpdateWatchlistResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :describe_domain, input: DescribeDomainRequest, output: DescribeDomainResponse, kind: :request},
      {name: :update_domain, input: UpdateDomainRequest, output: UpdateDomainResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: Nil, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
    }
  end
end
