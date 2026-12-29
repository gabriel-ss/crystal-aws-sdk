require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::OpenSearchMemory
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("OpenSearchMemory", "osm", "1.0", config, sdk_id: "OpenSearchMemory")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESPACE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESPACE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPACE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESPACE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESPACE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESPACE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESPACE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSPACES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSPACES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETEVENT        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETEVENT       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEVENT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEVENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMEMORY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMEMORY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEVENT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEVENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMEMORY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMEMORY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEVENT             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEVENT            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMEMORY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMEMORY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEVENTS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEVENTS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMEMORIES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMEMORIES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHEVENTS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHEVENTS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHMEMORIES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHMEMORIES      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMEMORY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMEMORY        = ::Set(::String){"ThrottlingException"}
    # Lists the tags for the specified space.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::OpenSearchMemory::ListTagsForResourceRequest, ::AWS::OpenSearchMemory::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds the specified tags to the specified space.
    json_operation tag_resource, "TagResource", ::AWS::OpenSearchMemory::TagResourceRequest, ::AWS::OpenSearchMemory::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from the specified space.
    json_operation untag_resource, "UntagResource", ::AWS::OpenSearchMemory::UntagResourceRequest, ::AWS::OpenSearchMemory::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a space. A space is an AWS resource that stores the events you
    # send and the memories extracted from them, and defines the memory
    # strategies that extract those memories.
    #
    # The operation returns before provisioning finishes, with `status`
    # `CREATING`. Call `GetSpace` until the status is `ACTIVE`, and then use
    # the space. If provisioning fails, the status becomes `FAILED` and
    # `statusReason` says why.
    json_operation create_space, "CreateSpace", ::AWS::OpenSearchMemory::CreateSpaceRequest, ::AWS::OpenSearchMemory::CreateSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESPACE, throttling_error_codes: THROTTLING_ERRORS_CREATESPACE},
      idempotency_token: true

    # Returns a space's configuration and status.
    json_operation get_space, "GetSpace", ::AWS::OpenSearchMemory::GetSpaceRequest, ::AWS::OpenSearchMemory::GetSpaceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSPACE, throttling_error_codes: THROTTLING_ERRORS_GETSPACE}

    # Updates a space's memory strategies, retention settings, or extraction
    # model. Supply only the fields to change. Omitted fields keep their
    # current values.
    #
    # If the request changes the set of strategies, a strategy's
    # configuration, a retention setting, or the extraction model, the space
    # moves to `UPDATING`. When the change is complete, the space returns to
    # `ACTIVE`, or moves to `FAILED` if the change can't be applied. While
    # the space is `UPDATING`, `GetSpace` returns the previous
    # configuration. A request that only changes strategy descriptions or
    # repeats the values the space has stored is applied immediately and
    # doesn't change the status. Sending a retention value that the space
    # never set also moves the space to `UPDATING`, even one that matches
    # the behavior without it, such as 90 for `eventExpiryDays` or 0 for
    # `memoryExpiryDays`. A space that is `CREATING`, `UPDATING`, or
    # `DELETING` can't be updated: the request fails with
    # `ConflictException`.
    json_operation update_space, "UpdateSpace", ::AWS::OpenSearchMemory::UpdateSpaceRequest, ::AWS::OpenSearchMemory::UpdateSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESPACE, throttling_error_codes: THROTTLING_ERRORS_UPDATESPACE}

    # Deletes a space and its memories. Deletion can't be undone. After you
    # delete the space, you can't retrieve its events, and the service
    # removes them when they reach their expiry.
    #
    # The operation returns with `status` `DELETING`. When deletion
    # finishes, `GetSpace` returns `ResourceNotFoundException`. If deletion
    # fails, the status becomes `FAILED`. A space that is `CREATING` or
    # `UPDATING` can't be deleted until that finishes: the request fails
    # with `ConflictException`. Deleting a space that is already `DELETING`
    # returns `DELETING` again.
    json_operation delete_space, "DeleteSpace", ::AWS::OpenSearchMemory::DeleteSpaceRequest, ::AWS::OpenSearchMemory::DeleteSpaceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESPACE, throttling_error_codes: THROTTLING_ERRORS_DELETESPACE}

    # Lists the spaces in your account in the current Region.
    json_operation list_spaces, "ListSpaces", ::AWS::OpenSearchMemory::ListSpacesRequest, ::AWS::OpenSearchMemory::ListSpacesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSPACES, throttling_error_codes: THROTTLING_ERRORS_LISTSPACES}

    # Gets up to 10 events by ID, each as `GetEvent` returns it, including
    # its payload.
    #
    # If you supply `actorId` or `sessionId`, every requested event must
    # match it. Each event has its own outcome. The operation reports an
    # event that it can't return in `errors` instead of failing, with an
    # error code named for the exception that `GetEvent` would return for
    # it. The operation reports both an event that doesn't exist and an
    # event outside the supplied scope as `RESOURCE_NOT_FOUND`.
    #
    # The exception is the space's customer managed AWS KMS key: if it is
    # disabled, pending deletion, can't be used for decryption, or was
    # deleted, the whole call fails with `ValidationException`, as
    # `GetEvent` does.
    json_operation batch_get_event, "BatchGetEvent", ::AWS::OpenSearchMemory::BatchGetEventRequest, ::AWS::OpenSearchMemory::BatchGetEventResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETEVENT, throttling_error_codes: THROTTLING_ERRORS_BATCHGETEVENT},
      endpoint_params: input.context_params

    # Submits an event (conversation turns, structured data, or a PDF
    # document stored in Amazon S3) to a session in a space.
    #
    # The operation returns as soon as the event is saved. `GetEvent` and
    # `ListEvents` return it immediately. `SearchEvents` returns it after
    # it's indexed. `SearchMemories` returns memories extracted from it only
    # after a strategy's extraction trigger fires and the memories are
    # indexed.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation create_event, "CreateEvent", ::AWS::OpenSearchMemory::CreateEventRequest, ::AWS::OpenSearchMemory::CreateEventResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENT, throttling_error_codes: THROTTLING_ERRORS_CREATEEVENT},
      endpoint_params: input.context_params,
      idempotency_token: true

    # Writes a memory that you have already formed, without extracting it
    # from events. The service embeds the text as given and stores it as a
    # memory of the named strategy. To have the service extract memories
    # from conversation turns, use `CreateEvent` instead.
    #
    # The operation returns before the memory is searchable. The returned
    # `memoryId` is final, but until the memory is indexed, `GetMemory`,
    # `UpdateMemory`, and `DeleteMemory` return `ResourceNotFoundException`
    # for it.
    #
    # If the request would exceed the service's rate for embedding requests,
    # it fails with `ThrottlingException`. Retry with exponential backoff.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation create_memory, "CreateMemory", ::AWS::OpenSearchMemory::CreateMemoryRequest, ::AWS::OpenSearchMemory::CreateMemoryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMEMORY, throttling_error_codes: THROTTLING_ERRORS_CREATEMEMORY},
      endpoint_params: input.context_params,
      idempotency_token: true

    # Deletes an event. Deletion can't be undone. The event stops appearing
    # in `SearchEvents` results shortly after you delete it. Deleting an
    # event that doesn't exist returns `ResourceNotFoundException`.
    #
    # Deleting an event doesn't delete the memories derived from it, because
    # a memory can combine content from several events. To remove them, use
    # `DeleteMemory`.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation delete_event, "DeleteEvent", ::AWS::OpenSearchMemory::DeleteEventRequest, ::AWS::OpenSearchMemory::DeleteEventResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEVENT, throttling_error_codes: THROTTLING_ERRORS_DELETEEVENT},
      endpoint_params: input.context_params

    # Deletes a memory, including its content and embedding. Deletion can't
    # be undone. Searches stop returning the memory shortly after you delete
    # it.
    #
    # Deleting a memory that no longer exists returns
    # `ResourceNotFoundException`, so the operation is not idempotent. If
    # you retry deletes, treat that error as success.
    #
    # A memory past its expiry (set from the space's `memoryExpiryDays` when
    # the memory is written) reads as not found: the operation returns
    # `ResourceNotFoundException`, as for a memory that was already deleted.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation delete_memory, "DeleteMemory", ::AWS::OpenSearchMemory::DeleteMemoryRequest, ::AWS::OpenSearchMemory::DeleteMemoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMEMORY, throttling_error_codes: THROTTLING_ERRORS_DELETEMEMORY},
      endpoint_params: input.context_params

    # Gets an event by ID, including its payload.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation get_event, "GetEvent", ::AWS::OpenSearchMemory::GetEventRequest, ::AWS::OpenSearchMemory::GetEventResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETEVENT, throttling_error_codes: THROTTLING_ERRORS_GETEVENT},
      endpoint_params: input.context_params

    # Gets a memory by ID, as returned by `SearchMemories` or
    # `ListMemories`. A memory that doesn't exist returns
    # `ResourceNotFoundException`. Unlike `SearchMemories`, this operation
    # also returns memories that consolidation has superseded.
    #
    # A memory past its expiry (set from the space's `memoryExpiryDays` when
    # the memory is written) reads as not found:
    # `ResourceNotFoundException`, the same answer as for an ID that does
    # not exist.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation get_memory, "GetMemory", ::AWS::OpenSearchMemory::GetMemoryRequest, ::AWS::OpenSearchMemory::GetMemoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMEMORY, throttling_error_codes: THROTTLING_ERRORS_GETMEMORY},
      endpoint_params: input.context_params

    # Lists the events in a session, sorted by time. Optionally limit the
    # results to events whose `eventTimestamp` falls between
    # `eventTimestampAfter` and `eventTimestampBefore`. Returns event
    # metadata only. Call `GetEvent` for the payload. For full-text or
    # relevance search, use `SearchEvents`.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation list_events, "ListEvents", ::AWS::OpenSearchMemory::ListEventsRequest, ::AWS::OpenSearchMemory::ListEventsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTEVENTS},
      endpoint_params: input.context_params

    # Lists a space's memories without a query, for example the most recent
    # memories or the memories of one strategy. Filter by strategy and
    # optionally by owning actor or session, sort by creation or update
    # time, and page through the results. Results have no relevance score.
    # To query or filter by metadata, use `SearchMemories`.
    #
    # If memories are written or deleted while you page, the results can
    # skip a memory or return it twice. You can page through only a limited
    # number of results. A request past that limit fails with
    # `ValidationException` (reason `invalidNextToken`), and the message
    # gives the limit.
    #
    # Memories past their expiry (set from the space's `memoryExpiryDays`
    # when each memory is written) are left out. Unlike `SearchMemories`,
    # this operation also returns memories that consolidation has
    # superseded.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation list_memories, "ListMemories", ::AWS::OpenSearchMemory::ListMemoriesRequest, ::AWS::OpenSearchMemory::ListMemoriesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMORIES, throttling_error_codes: THROTTLING_ERRORS_LISTMEMORIES},
      endpoint_params: input.context_params

    # Searches a space's events by relevance. It works like `SearchMemories`
    # without the memory type and strategy selector. The query is a subset
    # of the OpenSearch Query DSL. The service validates it, limits the
    # search to the actor in `actorId` and the sessions in `sessionIds`, and
    # returns ranked results. Each result is the matching chunk of an event,
    # not the whole event. You can page through only a limited number of
    # results. A request past that limit fails with `ValidationException`
    # (reason `invalidNextToken`), and the message gives the limit.
    #
    # If the results are larger than 5 MiB, the request fails with
    # `ValidationException` (reason `queryBodyTooLarge`). Lower
    # `maxResults`.
    #
    # If the request would exceed the service's rate for embedding requests,
    # it fails with `ThrottlingException`. Retry with exponential backoff.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation search_events, "SearchEvents", ::AWS::OpenSearchMemory::SearchEventsRequest, ::AWS::OpenSearchMemory::SearchEventsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHEVENTS, throttling_error_codes: THROTTLING_ERRORS_SEARCHEVENTS},
      endpoint_params: input.context_params

    # Searches a space's memories by relevance. The query is a subset of the
    # OpenSearch Query DSL. The service validates it, limits the search to
    # the requested strategies and to the actor in `actorId`, and returns
    # one ranked list of memories. You can page through only a limited
    # number of results. A request past that limit fails with
    # `ValidationException` (reason `invalidNextToken`), and the message
    # gives the limit.
    #
    # Memories past their expiry (set from the space's `memoryExpiryDays`
    # when each memory is written) are left out of the results. Only current
    # memories are returned: a memory that consolidation has superseded (an
    # older version of a fact that a newer memory replaced) is left out.
    #
    # If the results are larger than 5 MiB, the request fails with
    # `ValidationException` (reason `queryBodyTooLarge`). Lower
    # `maxResults`.
    #
    # If the request would exceed the service's rate for embedding requests,
    # it fails with `ThrottlingException`. Retry with exponential backoff.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation search_memories, "SearchMemories", ::AWS::OpenSearchMemory::SearchMemoriesRequest, ::AWS::OpenSearchMemory::SearchMemoriesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHMEMORIES, throttling_error_codes: THROTTLING_ERRORS_SEARCHMEMORIES},
      endpoint_params: input.context_params

    # Updates a memory in place. Supply only the fields to change. Omitted
    # fields keep their stored values. A request must supply `content` or
    # `metadata`, or it fails with `ValidationException`. Supplying
    # `content` re-embeds the memory. A change to metadata alone doesn't.
    #
    # The memory keeps its `memoryId` across updates. Shortly after an
    # update, searches stop returning the previous content.
    #
    # `memoryType` can't be changed. To change it, delete the memory and
    # create a new one.
    #
    # A memory past its expiry (set from the space's `memoryExpiryDays` when
    # the memory is written) reads as not found: the operation fails with
    # `ResourceNotFoundException` and changes nothing. An update does not
    # move the expiry.
    #
    # Concurrent updates to one memory are last-writer-wins. There is no
    # version check. To avoid lost updates, serialize your updates to a
    # memory.
    #
    # If you supply `content` and the request would exceed the service's
    # rate for embedding requests, it fails with `ThrottlingException`.
    # Retry with exponential backoff.
    #
    # If the space uses a customer managed AWS KMS key, the call can also
    # fail because of the key. It fails with `AccessDeniedException` if you
    # aren't allowed to use the key, and with `ThrottlingException` if AWS
    # KMS throttles the request. It fails with `ValidationException` if the
    # key is disabled, pending deletion, or deleted.
    json_operation update_memory, "UpdateMemory", ::AWS::OpenSearchMemory::UpdateMemoryRequest, ::AWS::OpenSearchMemory::UpdateMemoryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMEMORY, throttling_error_codes: THROTTLING_ERRORS_UPDATEMEMORY},
      endpoint_params: input.context_params

    def list_spaces_pages(input : ListSpacesRequest) : ::Iterator(ListSpacesResponse)
      Paginators::ListSpaces.new(self, input)
    end

    define_kwargs_overload(:list_spaces_pages, ListSpacesRequest, ::Iterator(ListSpacesResponse))

    def list_spaces_each_item(input : ListSpacesRequest) : ::Iterator(SpaceSummary)
      list_spaces_pages(input).flat_map do |page|
        page.spaces || ::Array(SpaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_each_item, ListSpacesRequest, ::Iterator(SpaceSummary))

    def list_events_pages(input : ListEventsRequest) : ::Iterator(ListEventsResponse)
      Paginators::ListEvents.new(self, input)
    end

    define_kwargs_overload(:list_events_pages, ListEventsRequest, ::Iterator(ListEventsResponse))

    def list_events_each_item(input : ListEventsRequest) : ::Iterator(EventSummary)
      list_events_pages(input).flat_map do |page|
        page.events || ::Array(EventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_events_each_item, ListEventsRequest, ::Iterator(EventSummary))

    def list_memories_pages(input : ListMemoriesRequest) : ::Iterator(ListMemoriesResponse)
      Paginators::ListMemories.new(self, input)
    end

    define_kwargs_overload(:list_memories_pages, ListMemoriesRequest, ::Iterator(ListMemoriesResponse))

    def list_memories_each_item(input : ListMemoriesRequest) : ::Iterator(MemoryListSummary)
      list_memories_pages(input).flat_map do |page|
        page.memories || ::Array(MemoryListSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memories_each_item, ListMemoriesRequest, ::Iterator(MemoryListSummary))

    def search_events_pages(input : SearchEventsRequest) : ::Iterator(SearchEventsResponse)
      Paginators::SearchEvents.new(self, input)
    end

    define_kwargs_overload(:search_events_pages, SearchEventsRequest, ::Iterator(SearchEventsResponse))

    def search_events_each_item(input : SearchEventsRequest) : ::Iterator(EventSearchSummary)
      search_events_pages(input).flat_map do |page|
        page.events || ::Array(EventSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_events_each_item, SearchEventsRequest, ::Iterator(EventSearchSummary))

    def search_memories_pages(input : SearchMemoriesRequest) : ::Iterator(SearchMemoriesResponse)
      Paginators::SearchMemories.new(self, input)
    end

    define_kwargs_overload(:search_memories_pages, SearchMemoriesRequest, ::Iterator(SearchMemoriesResponse))

    def search_memories_each_item(input : SearchMemoriesRequest) : ::Iterator(MemorySearchSummary)
      search_memories_pages(input).flat_map do |page|
        page.memories || ::Array(MemorySearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_memories_each_item, SearchMemoriesRequest, ::Iterator(MemorySearchSummary))

    # Waits until the space is `ACTIVE`.
    def wait_until_space_active(input : GetSpaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSpaceResponse
      AWS::Waiters.poll(
        waiter_name: "SpaceActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetSpaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_space(input)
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
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "retry"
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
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
      end.as(GetSpaceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_space_active, GetSpaceRequest, GetSpaceResponse)

    # Waits until the space is deleted.
    def wait_until_space_deleted(input : GetSpaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSpaceResponse?
      AWS::Waiters.poll(
        waiter_name: "SpaceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetSpaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_space(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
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
      end.as(GetSpaceResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_space_deleted, GetSpaceRequest, GetSpaceResponse?)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_space, input: CreateSpaceRequest, output: CreateSpaceResponse, kind: :request},
      {name: :get_space, input: GetSpaceRequest, output: GetSpaceResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: UpdateSpaceResponse, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: DeleteSpaceResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :batch_get_event, input: BatchGetEventRequest, output: BatchGetEventResponse, kind: :request},
      {name: :create_event, input: CreateEventRequest, output: CreateEventResponse, kind: :request},
      {name: :create_memory, input: CreateMemoryRequest, output: CreateMemoryResponse, kind: :request},
      {name: :delete_event, input: DeleteEventRequest, output: DeleteEventResponse, kind: :request},
      {name: :delete_memory, input: DeleteMemoryRequest, output: DeleteMemoryResponse, kind: :request},
      {name: :get_event, input: GetEventRequest, output: GetEventResponse, kind: :request},
      {name: :get_memory, input: GetMemoryRequest, output: GetMemoryResponse, kind: :request},
      {name: :list_events, input: ListEventsRequest, output: ListEventsResponse, kind: :request},
      {name: :list_memories, input: ListMemoriesRequest, output: ListMemoriesResponse, kind: :request},
      {name: :search_events, input: SearchEventsRequest, output: SearchEventsResponse, kind: :request},
      {name: :search_memories, input: SearchMemoriesRequest, output: SearchMemoriesResponse, kind: :request},
      {name: :update_memory, input: UpdateMemoryRequest, output: UpdateMemoryResponse, kind: :request},
    }
  end
end
