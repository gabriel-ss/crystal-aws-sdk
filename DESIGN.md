# SDK design

This guide is for contributors working on the generator, shared runtime, or service customizations. For installation and usage examples, start with the [README](README.md).

The SDK has two main parts. The **generator** translates AWS service models into typed Crystal clients, data types, serializers, and endpoint resolvers. The **handwritten runtime** handles authentication, HTTP connections, retries, and streaming across services.

## Contents

- [Repository boundaries](#repository-boundaries)
- [Model processing and generation](#model-processing-and-generation)
- [Generated API conventions](#generated-api-conventions)
- [Configuration, identity, and endpoint resolution](#configuration-identity-and-endpoint-resolution)
- [Request execution and middleware](#request-execution-and-middleware)
- [Retries, cancellation, and resource ownership](#retries-cancellation-and-resource-ownership)
- [Streaming and checksums](#streaming-and-checksums)
- [Service customizations](#service-customizations)
- [Testing and compatibility evidence](#testing-and-compatibility-evidence)
- [Model refreshes and releases](#model-refreshes-and-releases)
- [Compilation cost and extension boundaries](#compilation-cost-and-extension-boundaries)

## Repository boundaries

| Location | Responsibility | Ownership |
| --- | --- | --- |
| `api-models-aws/` | AWS Smithy JSON models, pinned through a Git submodule | Upstream input |
| `vendor/protocol-tests/` | Smithy protocol-test models and synthetic fixtures | Committed test input |
| `src/codegen/models/` | Parse service shapes and traits | Handwritten |
| `src/codegen/render/` | Resolve naming, shape relationships, operation metadata, and expressions | Handwritten |
| `src/codegen/writers/` | Emit Crystal source and generated specs | Handwritten |
| `src/aws-sdk/<service>.cr` | Service entry point | Generated |
| `src/aws-sdk/<service>/` | Client, shapes (mostly in macro form), endpoint resolver, service error base, and paginators | Generated |
| `src/aws-sdk/core/` | Shared runtime, codecs, authentication, transport, and macros | Handwritten |
| `src/aws-sdk/customizations/` | Service-specific behavior and convenience APIs | Handwritten |
| `src/aws-sdk/presigner.cr` | Opt-in operation presigning | Handwritten |
| `src/aws-sdk/testing.cr` | Opt-in client stubs | Handwritten |
| `src/aws-sdk/compile_check/` | Programs that instantiate each service's generated API | Generated |
| `spec/endpoint_tests/` | Tests emitted from service endpoint fixtures | Generated |
| `spec/protocol_tests/` | Generated wire tests plus a handwritten runner | Mixed |

Service paths are lowercase, such as `aws-sdk/bedrockruntime`; Crystal namespaces preserve their canonical casing, such as `AWS::BedrockRuntime`.

The repository includes generated service files so applications can use the shard without running the generator or loading AWS models. Regeneration replaces these files. Make lasting changes in the generator or a [service customization](#service-customizations).

## Model processing and generation

The entry point is [generate.cr](src/codegen/generate.cr). Its main stages are:

```mermaid
flowchart TD
    A[AWS service models] --> C[Parse shapes and traits]
    B[Protocol-test models] --> C
    C --> D[Normalize models and resolve names]
    D --> E[Derive service and operation metadata]
    E --> F[Emit service APIs and endpoint resolvers]
    E --> G[Emit protocol and endpoint tests]
    E --> H[Emit compilation checks]
    F --> I[Format generated output]
    G --> I
    H --> I
```

The generator selects the latest version directory for each service in the checked-out model corpus. It also reads the vendored protocol-test JSON files through the same shape parser and rendering machinery. For fixture bundles containing several services, it identifies the primary protocol-test service instead of relying on JSON ordering.

The generator emits only shapes reachable through a service's operations, resources, and service-level errors. Service-level errors apply to every operation.

### Wire protocols

Protocol-specific writers generate code to encode requests and decode responses and errors. The SDK supports AWS JSON 1.0 and 1.1, REST JSON, REST XML, AWS Query, EC2 Query, and Smithy RPC v2 CBOR. An unsupported protocol produces a warning and fails generation by default.

When a service offers RPC v2 CBOR alongside another protocol, the generator selects CBOR. Its shapes reuse AWS JSON member keys and add CBOR encoding and decoding. The generator skips CBOR event-stream operations and prints a note for each one.

[ClientWriter](src/codegen/render/client.cr) derives the service settings used by all client writers. [RestClient](src/codegen/writers/rest_client_writer.cr) emits request bindings and streaming overloads for both REST protocols. [EventStreamWriter](src/codegen/writers/event_stream_writer.cr) emits the event and exception decoders shared by REST and AWS JSON. The AWS JSON writer handles its initial response frame separately.

Legacy string `enum` traits are normalized into the modern enum representation before rendering. That keeps downstream enum handling uniform. [Renderer state](src/codegen/render/state.cr) belongs to one service and carries its shape catalog, naming overrides, operation input/output renames, and protocol. Shared model traversal includes operations reached through service resources.

[The orchestrator](src/codegen/render/orchestrator.cr) emits each service and checks for collisions with generated names such as `Client` and `ServiceError`. Shape fragments are sorted by shape ID and collected into one `shapes.cr`, with deduplicated requires and a shared service-module wrapper. This reduces file count and makes generated diffs easier to review. Formatting is part of generation; the model revision, generator revision, and compiler/tooling version all matter when comparing outputs.

### Generated service files

A typical service has this layout:

```text
src/aws-sdk/
├── s3.cr
└── s3/
    ├── client.cr
    ├── endpoint_resolver.cr
    ├── paginators.cr
    ├── service_error.cr
    └── shapes.cr
```

The entry point uses explicit requires for generated files. The client is loaded before shapes so its supporting macros are available; paginators follow shapes because their iterator element types must be defined. Endpoint resolution reopens the client with its typed parameter structure and resolver method. See [module_writer.cr](src/codegen/writers/module_writer.cr).

Each client includes a protocol runtime module from [core/clients](src/aws-sdk/core/clients). Generated operation methods validate and serialize inputs, pass operation traits and endpoint parameters to the runtime, then construct typed outputs or raise typed service errors.

### Regeneration boundaries

Run the generator from the repository root. Initialize the pinned model submodule once, then choose a scoped or full run.

```sh
git submodule update --init api-models-aws

# Regenerate selected services and their associated checks.
AWS_CODEGEN_SELECT=s3,dynamodb crystal run src/codegen/generate.cr

# Alternatively, regenerate all supported services and protocol-test services.
crystal run src/codegen/generate.cr
```

`AWS_CODEGEN_SELECT` takes a comma-separated list of model directory names or protocol-test filenames without the `.json` extension. If you update the model submodule, review the revision change alongside the regenerated code.

Generation cleans the relevant output before writing replacements. A scoped run preserves unselected service outputs and leaves the combined protocol compilation-check program unchanged. A full run also removes stale generated service and test artifacts. The cleanup preserves `core/`, `customizations/`, `presigner.cr`, and `testing.cr`; compilation checks are regenerated. `--clean` performs cleanup without regeneration and respects the service selection.

**Check the diff even if generation fails.** The generator can write files before it exits with a nonzero status. By default, any warning triggers that exit. `--allow-warnings` or `AWS_CODEGEN_ALLOW_WARNINGS=1` lets the run succeed with warnings. Review the reported gaps before using the output.

## Generated API conventions

The API conventions are derived from model shapes and shared writers. DynamoDB's `AttributeValue`, for example, uses the same union generation as other services.

### Structures, enums, and unions

- **Structures:** fields use nilable storage with a nullable reader, a raising `field!` reader, and a setter. Required input constraints are checked by generated validation; required response fields are not assumed to be present during deserialization. Modeled defaults and input/output roles are handled by the structure writer. `false` is a value, not an absent field.
- **Operation inputs:** keyword overloads derive from the input constructor, keeping the keyword and typed-request forms consistent. Input/output naming is normalized where appropriate to `Request` and `Response`.
- **Enums:** generated enums preserve wire spellings. Fields allow the enum or a raw string, so a newer AWS value can survive deserialization without requiring an immediate SDK update.
- **Unions:** each union is a module containing `Variants`, an encompassing `Type` alias, factories, and serialization helpers. Factories return the union type so collection literals can infer a common element type under Crystal's invariant collection types. Variant readers follow `as_<variant>` and `as_<variant>?` conventions. Unknown members become `Unknown`, which cannot be serialized into a request.
- **Documents:** `AWS::Document` provides recursive JSON-like values. Numbers that cannot be represented losslessly in machine types retain their original numeric text rather than being rounded. It does not implement arbitrary-precision arithmetic.
- **Errors:** generated modeled exceptions inherit through a service-specific `ServiceError` to `AWS::ServiceError`, and carry a typed payload. Shared error metadata includes status, AWS error code, request IDs, raw body, and underlying cause where available. Runtime errors inherit from `AWS::Error`.

Sensitive traits also affect generated diagnostic representations and whether response bodies can appear in SDK debug logs. Forward-compatibility callbacks report unknown enum values or attempted unknown-union serialization without changing their basic handling.

Relevant implementations are [structure_writer](src/codegen/writers/structure_writer.cr), [union_writer](src/codegen/writers/union_writer.cr), [runtime macros](src/aws-sdk/core/macros), and [Document](src/aws-sdk/core/document.cr).

### Macro form

Most generated files contain declarations that Crystal macros expand at compile time. This abbreviated DynamoDB example shows how the generator declares the fields of a request and the operation that accepts it.

```crystal
class GetItemRequest
  include ::JSON::Serializable
  include ::AWS::Core::ShapeDSL::Lazy

  member table_name : ::String, "TableName", required: true, nonblank: true
  member key : ::Hash(::String, AWS::DynamoDB::AttributeValue::Type), "Key",
    converter: AWS::DynamoDB::AttributeValue::JSONHashValueConverter, required: true
  member consistent_read : ::Bool, "ConsistentRead"
  define_shape_methods
end

json_operation get_item, "GetItem", ::AWS::DynamoDB::GetItemRequest, ::AWS::DynamoDB::GetItemResponse,
  errors: [InternalServerError, ResourceNotFoundException, ThrottlingException],
  traits: {endpoint_discovery_modeled: true}
```

[`ShapeDSL`](src/aws-sdk/core/macros/shape_dsl.cr) turns each `member` declaration into field storage and accessors. `define_shape_methods` generates the constructor. Each field carries only the annotations its readers need.

| Annotation | Purpose |
| --- | --- |
| `JSON::Field` | Map a member to its wire name for `JSON::Serializable`. |
| `ShapeField` | Record validation flags and CBOR keys. |
| `HttpBinding`, `QueryBinding`, `XmlRead` | Describe REST bindings (`http:`), Query encoding (`query:`), and XML decoding (`xml_read:`). |

`ShapeDSL::Lazy` uses these declarations for validation and default correction. Each protocol adds the modules it needs from `Http`, `XmlDecoding`, `QueryEncoding`, and `CborCoding`. Crystal instantiates their methods only for the structures a program uses. Runtime helpers such as `HttpField`, `HttpPayload`, `XML`, `QueryEncoder`, and `CBOR` handle individual values.

The [client modules](src/aws-sdk/core/clients) define `json_operation`, `rest_operation`, `query_operation`, and `cbor_operation`. Each macro generates the operation method, its keyword overload, and a request preparation helper where the protocol supports presigning. The [error macros](src/aws-sdk/core/macros/error_dsl.cr) (`json_error`, `query_error`, and `cbor_error`) generate exception classes around typed payloads.

The writers still emit expanded code for REST XML services, unions, event streams, structures with streaming payloads or checksum-validated output, and errors with a member bound to the HTTP payload. RPC v2 CBOR has no expanded form. If its macros cannot express a shape, generation stops.

#### Working with Crystal macros

- `case` and `next` can't run inside macro code; use `if`/`elsif` chains and guard conditions.
- Macro variables don't survive between `{% %}` tags in a method body unless the body is wrapped in `{% begin %}…{% end %}`.
- An assignment inside a block's predicate (`fields.select { |f| (x = …) && x }`) silently does nothing; assign in a separate statement.
- `@type.instance_vars` is only available inside method bodies, which is why the generic methods are methods and not macros.
- Keep `macro included` hooks small. Crystal expands and parses a hook for every including type, potentially thousands per service. It parses a module method once and expands it only for types the program uses. For example, the `XmlDecoding` hook defines only `from_xml`, which calls the module's `initialize(*, __xml_reader)` overload.
- Constants in a module method resolve in the module's scope. Keep snippets that use unqualified service types in the shape itself, as `member` does with generated class methods.
- An annotation attaches to the next declaration, so anything `member` emits between its annotations and the instance variable would take them.
- Interpolating a `StringLiteral` keeps its quotes; emit it with `{{x}}` rather than `.stringify`.

### Operation metadata and optional APIs

The generated [OPERATIONS manifest](src/codegen/writers/client_operations_manifest.cr) records each emitted method's name, input/output types, call kind, and relevant presigning exclusions. Runtime operation traits separately describe behavior such as request/response streaming, checksums, compression, unsigned authentication, and retryable modeled errors.

The testing and presigning macros consume the manifest instead of maintaining another operation list:

- `aws-sdk/testing` sets a sentinel inspected by deferred macro expansion. Stubbing methods are emitted only when testing is enabled, independent of service/testing require order.
- `enable_presigning_for` adds methods that consume generated request-preparation helpers. The helpers reuse serialization and endpoint parameters without dispatching HTTP. Presigning then resolves the endpoint and signs the prepared request. Operations requiring unsupported checksum handling are excluded; AWS JSON clients do not provide the generic preparation surface this macro needs.

### Pagination and waiters

[Paginator generation](src/codegen/writers/paginators_writer.cr) turns modeled token paths into lazy iterators over the underlying client operation. Tokens retain their modeled types, including map-valued tokens. End-of-pagination handling includes empty and repeated tokens. The client gets `_pages` helpers and, where a result collection can be identified, `_each_item` helpers. Calling the public operation means stubs exercise the same pagination loop.

Waiters combine generated acceptor predicates with the shared [polling runtime](src/aws-sdk/core/waiters.cr). [WaiterPath](src/codegen/render/waiter_path.cr) parses supported JMESPath expressions and emits typed field access and comparisons; polling does not serialize responses into JSON to evaluate them. The shared loop owns timing, backoff, and failure metadata. Generated return types account for success through a response, an error indicating absence, or both.

Unsupported acceptors produce generation warnings rather than being silently treated as implemented. Extending waiter expression support requires changes to the lowering logic and corresponding expression tests.

## Configuration, identity, and endpoint resolution

[AWS::Config](src/aws-sdk/core/config.cr) is a value object describing the chosen region, credential providers, transport settings, and behavioral overrides. Its `.default` and `.for_profile` factories delegate discovery to separate resolvers. `.new` requires an explicit region and credential provider; some ambient settings, such as endpoint and retry overrides, are resolved later by the runtime.

Configuration preserves the provenance of settings where precedence depends on it. For example, explicit and profile-sourced endpoint URLs occupy separate fields, allowing service environment overrides to outrank a profile while remaining below a code override. Retry settings use a similar distinction. Collapsing those fields prematurely would make precedence impossible to apply correctly.

Config copies retain references to providers and deliberately shared state, including the clock-skew correction slot. Mutable collection inputs are copied at construction. A config value is therefore not a deep snapshot of credentials or all runtime state.

### Credential and authentication boundaries

[CredentialsResolver](src/aws-sdk/core/credentials_resolver.cr) chooses providers; providers in [core/auth](src/aws-sdk/core/auth) obtain and refresh credentials. Region discovery is separate. An unresolved credential chain can be represented without immediately raising, so operations that do not need SigV4 credentials remain constructible. Explicitly selected missing or malformed profiles still fail rather than silently choosing another identity.

The SDK selects authentication in two stages.

1. At client construction, [`PooledClient`](src/aws-sdk/core/clients/pooled_client.cr) chooses between bearer authentication and request signing. A service-specific bearer environment variable supplies a token and gives bearer authentication priority. Providing a token provider alone leaves the service's declared order in effect unless `auth_scheme_preference` overrides it.
2. For each signed request, [`EndpointResolver`](src/aws-sdk/core/endpoint_resolver.cr) moves preferred schemes to the front of the endpoint's `authSchemes` list and picks the first supported signing scheme. If the endpoint offers only SigV4 or omits signing schemes, a client declaring `SIGV4A_DECLARED` can still use SigV4a when preferred. In that case it signs for the client's region.

Operation metadata marks unsigned operations explicitly. [`SigV4aSigner`](src/aws-sdk/core/sigv4a_signer.cr) shares SigV4's canonicalization and uses the Crystal [P256 implementation](src/aws-sdk/core/p256.cr) for ECDSA signatures with RFC 6979 deterministic nonces. The [AWS signing test suite](vendor/aws-signing-test-suite) provides compatibility fixtures.

Credential refresh, S3 Express session acquisition, and endpoint discovery can themselves require HTTP requests. Neither S3 Express nor discovery sends another request once the calling operation is cancelled; discovery also aborts the one in flight, while an S3 Express request is left to its read timeout. A credential refresh is shared, so a cancelled operation does not start one, but a refresh already under way finishes for the other callers, bounded by its own timeouts.

### Compiled endpoint rules

[EndpointResolverWriter](src/codegen/writers/endpoint_resolver_writer.cr) lowers each service's Smithy endpoint rules into `Client.resolve_endpoint`. Parameters, intermediate values, and function results use concrete Crystal types. Common operations become native expressions; AWS-specific functions call [typed endpoint builtins](src/aws-sdk/core/endpoints/builtins.cr). Normal service dispatch does not interpret the endpoint JSON rules at runtime.

Resolution combines config builtins, input-bound context parameters, static operation parameters, and operation context parameters. The result includes the URL, endpoint headers, and authentication/signing properties. The shared [EndpointResolver](src/aws-sdk/core/endpoint_resolver.cr) owns ambient URL override precedence and base-endpoint construction, rather than replacing the generated service rules.

The base endpoint initializes transport configuration; it does not fix the destination for every operation. Final routing may depend on a bucket, ARN, account, or discovered endpoint. S3 path reconciliation removes a bucket segment already represented in the endpoint hostname before the endpoint's path prefix is added.

Unknown endpoint functions or builtins fail lowering. Add support in the writer and typed runtime helpers, backed by endpoint fixtures, rather than guessing an endpoint or introducing a competing rule interpreter.

## Request execution and middleware

Buffered and streaming calls enter [PooledClient](src/aws-sdk/core/clients/pooled_client.cr) through `dispatch` and `stream_dispatch`. Both use `execute_request` to resolve the endpoint and establish cancellation scope. Each call to `execute_attempt` checks out a connection and fires the attempt's hooks. Streaming calls run `consume_stream` while holding the lease.

[Middleware::Pipeline](src/aws-sdk/core/middleware/pipeline.cr) wraps a terminal HTTP call in an ordered list. The first entry is outermost. Requests proceed inward and responses and exceptions unwind outward. A middleware receives the current context and a continuation, so it can transform a request, observe a result, or invoke the inner chain again.

[`PooledClient.default_pipeline`](src/aws-sdk/core/clients/pooled_client.cr) assembles the middleware in this order.

```text
OperationTimeout
  service_middlewares
  UserAgent
  LambdaRecursionDetection
  EndpointPathPrefix
  Compression
  ContentMd5
  RequestChecksum
  ContentLength
  Retry
    SdkInvocationHeaders
    retried_service_middlewares
    ResponseChecksum
    AttemptTimeout
    Signing OR BearerSigning
    HTTP terminal
```

Each middleware before `Retry` runs once per operation. The entries nested under `Retry` run once per attempt. Responses travel back through the same middleware in reverse order.

The operation timeout starts when the request enters the pipeline, after input validation, initial serialization, and initial endpoint resolution.

The placement encodes several requirements:

1. The operation deadline encloses service-specific preparation, retries, signing, and backoff.
2. Service path reconciliation happens before applying an endpoint path prefix.
3. Compression and request checksum preparation run before the retry snapshot; repeating them could transform already transformed bytes.
4. Content length follows checksum preparation because trailer checksums replace the raw body size with the aws-chunked encoded size.
5. Invocation headers reflect the current attempt, and signing runs again for each attempt.
6. Retried service response transforms run before retry classification sees the result. S3 errors carried in HTTP 200 responses are an example.

The two service middleware slots are runtime/generator integration points. Generated application-facing `Client.new` constructors generally accept a config; they do not expose these slots as a general plugin registration API.

### Context and observability

`OperationTraits` holds behavior derived from the model. `Context` holds the current HTTP request, endpoint, config, operation identity, and attempt state. `OperationScope` holds cancellation state that must remain reachable across attempts.

Observability hooks fire around actual wire attempts. A received HTTP error status is a response event; a failure before receiving a response is an error event. Events include timing and pool wait information. Hook exceptions are logged and swallowed to preserve request execution. The events carry real request/response objects, so external logging needs explicit redaction.

## Retries, cancellation, and resource ownership

### Retry ownership

Each client owns its retry quota and, in adaptive mode, its rate limiter. They are reused across operations so many simultaneous failing calls cannot each behave as if the client has a fresh retry budget. The retry loop combines failure classification, configured attempt limits, quota, request replayability, and response-consumption state. When quota prevents another retry, it returns or raises the last underlying outcome rather than manufacturing a quota-exhaustion service error.

[RetryMiddleware](src/aws-sdk/core/middleware/retry.cr) snapshots the prepared request and initial body position. Subsequent attempts receive independent request headers and endpoint objects. Memory bodies get independent read positions; `File` and `RetryableFileBody` bodies reopen their paths for a retry. A generic IO is not considered replayable merely because it exposes a seek-like method.

Independent attempt state matters when a timed-out worker is still unwinding. Rewinding its live body or mutating its headers in place could corrupt the replacement attempt. Shared flags, including whether a response has already been delivered, prevent a late attempt from causing user-visible replay.

[PatchedHTTPClient](src/aws-sdk/core/patched_http_client.cr) disables the standard library's implicit retry-once behavior. Otherwise, an HTTP resend could occur outside SDK attempt accounting, body replay rules, and observability. Its cancellation poison flag also prevents a closed, cancelled connection from lazily reconnecting and sending afterward.

### Timeout and cancellation scopes

Attempt and operation timeouts use watchdog fibers and cancellation handles. An attempt timeout cancels that attempt and can permit a retry; an operation timeout cancels the shared scope and is terminal. Handles cover already-cancelled checkout, waiting for a pool slot, and an active connection. Backoff and adaptive-rate waits also observe cancellation.

[OperationScope](src/aws-sdk/core/middleware/operation_scope.cr) is shared by attempt contexts; request mutations and attempt cancellation belong to the individual context. Shared collections use locks and cancellation flags use atomics because work and watchdog fibers may execute concurrently. New middleware state should follow the same distinction: state needed after an attempt is abandoned belongs to the operation scope.

[CancellationContext](src/aws-sdk/core/cancellation_context.cr) propagates enclosing cancellation to nested authentication and discovery requests. Pre-wire guards prevent work that finished preparation too late from sending after cancellation. Closing the socket alone is insufficient: code that has not yet acquired a socket also needs a cancellation check.

For streaming responses, operation and attempt watchdogs are disarmed immediately before entering the consumer's block. Their coverage ends at response handoff, not at the end of an arbitrarily long application read. Socket read timeouts still apply. Once the response is handed to the consumer, retries cannot restart its block.

### Connection ownership

[HostPools](src/aws-sdk/core/host_pools.cr) selects a pool using the final destination host and port. S3 virtual-hosted endpoints, access points, and acceleration therefore affect the actual TCP destination as well as the signed Host header. Transport/TLS configuration originates with the client config. Pool capacity is per destination, not an aggregate cap across a client's hosts.

[ConnectionPool](src/aws-sdk/core/connection_pool.cr) owns checkout, cancellation attachment, leases, idle expiry, and release/discard decisions. A connection with an incomplete or failed response must not return to the idle pool with unread bytes. Fully idle dormant host pools can also be evicted. Closing a client is permanent; later operations cannot create fresh pools behind that closed client.

## Streaming and checksums

Raw response bodies and AWS event streams are different contracts:

| Response kind | Generated API and runtime ownership |
| --- | --- |
| Ordinary response | Decode a buffered body into the operation response. |
| Raw streaming body | Yield an IO-backed response inside a block. A non-block overload buffers the body before returning. |
| Event stream | Yield a response containing a typed event iterator; iteration occurs within the request block. |

Generated streaming dispatch keeps the connection lease alive while the consumer runs. It marks response consumption before invoking user code, so user exceptions and mid-read failures do not trigger another invocation of that code. Buffered convenience calls still consume the full stream; explicit helpers such as S3's `get_object_buffered` can impose a size limit.

The [event-stream runtime](src/aws-sdk/core/event_stream) checks binary framing and CRCs. Generated callbacks translate event payloads into union variants and modeled exceptions. Blob event payloads are raw bytes; structured event payloads use their generated decoders. Unknown events become unknown variants, while error/exception frames raise service errors. The runtime iterator does not need to know service-specific union classes.

Request checksums may be inline or use AWS chunked trailers. The checksum middleware chooses supported handling before content length and signing. Trailer framing and replay must remain consistent across attempts; merely adding a checksum header is insufficient. The transport's [trailer request implementation](src/aws-sdk/core/clients/trailer_request.cr) owns the corresponding wire framing.

Response validation selects an implemented algorithm permitted by the operation and present in the response. Buffered bodies can be verified before returning; streamed bodies use a hashing IO and can report a mismatch at EOF. A partial read cannot prove whole-body integrity. Multipart composite checksums and unsupported XXHASH algorithms are not validated as whole-object digests. These limits must remain visible in user-facing documentation when checksum support changes.

## Service customizations

Customizations cover behavior beyond the generic model translation. Their placement follows how they affect execution:

| Form | Use when | Existing example |
| --- | --- | --- |
| Composition | A helper coordinates public operations | S3 `TransferManager` |
| Class extension | A convenience method adapts the existing client or shape API | S3 buffered download helper and body setters |
| Generator-installed middleware | Every relevant request or response needs a service-specific transform | Route53 ID normalization, S3 path/session handling, DynamoDB CRC32 validation |
| Generated operation integration | Behavior belongs at a specific operation boundary | SQS message MD5 validation |

For new convenience APIs, composition keeps the generator independent of the helper. For wire behavior, choose the integration point based on whether it must run once or on every retry, and whether it operates before serialization, on the serialized request, or on the decoded response.

### Entry points and generator hooks

The generated service entry point conditionally requires `customizations/<service>/<service>.cr` when that file exists. For S3:

```text
src/aws-sdk/customizations/s3/
├── s3.cr
├── transfer_manager.cr
└── buffered.cr
```

The customization entry point explicitly requires its files. A middleware needed by generated client construction can instead be required directly by the protocol writer; [Route53's ID prefix normalization](src/aws-sdk/customizations/route53/id_prefix_strip.cr) uses this route. Some service-specific runtime code lives under `core/middleware/` because it is part of dispatch and shared integration, so the customization directory is not a complete inventory of service special cases.

The [REST XML writer](src/codegen/writers/rest_xml_client_writer.cr) installs S3 path reconciliation and S3 Express session handling outside retry, and S3 HTTP-200 error interpretation inside retry. The [JSON writer](src/codegen/writers/json_client_writer.cr) integrates endpoint discovery, Machine Learning prediction routing, DynamoDB CRC32 validation, and SQS-specific behavior where applicable.

Endpoint rules remain the source of modeled routing. Prefer extending endpoint lowering or its builtins for a newly supported rule construct; use middleware for behavior the model does not express or for reconciling model output with protocol serialization.

### Multipart composition

[TransferManager](src/aws-sdk/customizations/s3/transfer_manager.cr) calls the public multipart operations. A reader feeds bounded part buffers to worker fibers, workers upload parts concurrently, and completion sorts the results by part number. Each part is buffered independently for checksumming and retry. Memory use scales with configured part size and concurrency rather than the whole object.

The manager adjusts part size for sufficiently large size-aware sources, attempts to abort on failure, and handles empty input through an ordinary object upload after aborting the empty multipart session. It implements uploads; it is not a parallel download manager. Because it composes public methods, ordinary client stubs can exercise its orchestration.

## Testing and compatibility evidence

Different test layers answer different questions:

| Layer | What it establishes | What it does not establish |
| --- | --- | --- |
| `spec/codegen/` | Model-to-source behavior, regressions, and generated API shape | Live service behavior |
| `spec/endpoint_tests/` | Generated resolvers match modeled endpoint fixtures | DNS or network availability |
| `spec/protocol_tests/` | Request/response serialization against Smithy fixtures | Production transport behavior in every environment |
| `spec/core/` and service specs | Runtime mechanisms, service behavior, error cases, and stubs | Complete service coverage |
| `spec/e2e/` | Local HTTP fixture tests, including connection and retry behavior | Live AWS compatibility |
| `spec/integration/` | A smoke test per protocol against AWS Emulator (`scripts/emulator_test.sh`) | Compatibility with every AWS service or feature |
| Examples that use [`mt_stress`](spec/support/mt_stress.cr) | Selected shared-state and concurrent execution regressions | A blanket thread-safety proof |
| Generated compilation checks | Reachable generated methods type-check when instantiated | Runtime correctness or deployed behavior |

The [protocol runner](spec/protocol_tests/runner.cr) checks captured HTTP requests against modeled request fixtures and decoded responses against response fixtures. [vendor/protocol-tests/build.sh](vendor/protocol-tests/build.sh) rebuilds the vendored protocol inputs with the Smithy toolchain; ordinary SDK users do not need that toolchain. Synthetic union fixtures cover cases such as recursive types and naming collisions that ordinary service examples may miss.

Generated endpoint tests clear ambient endpoint overrides to keep fixtures deterministic. Run the integration suite separately: its environment deliberately configures an endpoint, and mixing the two suites in one process can remove that setting.

### Compilation checks and transport-specific checks

Crystal checks method bodies when they are instantiated. Requiring a generated service alone does not establish that every operation compiles. [CompileCheckWriter](src/codegen/writers/compile_check_writer.cr) emits calls that exercise operation methods, keyword overloads, paginator iteration, waiters, and streaming forms.

Choose the checks that exercise your change.

```sh
# Type-check the generated S3 API without producing a binary.
crystal build src/aws-sdk/compile_check/s3.cr --no-codegen

# Check wire formats.
crystal spec spec/protocol_tests/

# Run every spec. This takes about 16 GB of memory.
crystal spec

# Run them in the groups CI uses, which need less.
scripts/run_specs.sh all

# Check every generated service.
scripts/compile_check_fleet.sh

# Run integration specs against AWS Emulator.
scripts/emulator_test.sh
```

The fleet script checks services sequentially by default and writes failure logs under `/tmp/cc-fleet`.

Specs stub HTTP with [`StubHTTP`](spec/support/stub_http.cr), which replaces the socket and nothing above it: requests are parsed from the bytes the production client wrote, and responses are read back from bytes. Outside `StubHTTP.wrap`, only connections to the local machine are allowed.

### Stub boundaries

The test macro adds class-wide stubs to real client classes and records typed calls. Unstubbed operations fail by default in an application's test build; the SDK's own [spec helper](spec/spec_helper.cr) explicitly permits fallthrough because its suite mixes stubs with wire-path tests. It also resets registered stubs between examples.

Stubs intercept operation dispatch, so a passing stub test is not evidence that serialization, signing, or transport works. It is evidence about code using the client, including paginator, waiter, and transfer orchestration. Event streams have an in-memory iterator constructor that can interleave events and exceptions without constructing binary frames.

## Model refreshes and releases

The services are generated from the `api-models-aws` submodule, pinned to one upstream commit (`AWS::MODELS_COMMIT`). A [weekly workflow](.github/workflows/refresh-models.yml) runs [`scripts/refresh_models.sh`](scripts/refresh_models.sh), which moves the submodule to upstream's latest commit, regenerates, bumps the patch version and saves the release notes as a draft release. Once CI and a compile check of the changed services pass, the workflow pushes the result to `main`, which releases that version; nobody has to review it. When something fails, it opens a pull request instead.

Model refreshes are always patch releases, as in the AWS SDKs for Java and Python. The notes' "Removed or changed" section lists the changes that `smithy diff` reports as backward-incompatible and that also change the generated Crystal API, such as removed operations, members or enum values, changed member types, and newly required members. Wire-only changes, which a regenerated client follows, aren't listed.

Changes to the runtime or the generator are minor releases: write the notes in a draft GitHub release named `v<version>`, then commit the new version in `shard.yml`, the only place it is written. The refresh refuses to run while `src/` has changes since the last release, because its notes wouldn't mention them.

A release commit changes only `shard.yml`, and its message is the version. Once CI passes on `main`, its [`release` job](.github/workflows/ci.yml) publishes the version's draft release, which creates the `v<version>` tag. Without a draft, or with an empty one, nothing is released.

## Compilation cost and extension boundaries

Service-specific requires keep application compilation proportional to the selected APIs. Grouping shapes reduces filesystem overhead, but does not make compiling hundreds of services into one program inexpensive. Compile each service separately for broad API checks; increasing the fleet script's concurrency increases compiler memory pressure. Keep generated compilation-check programs outside normal service require trees.

### Current limitations

- The generator omits operations requiring HTTP/2, including bidirectional event streams and Kinesis `SubscribeToShard`. It also skips event streams over RPC v2 CBOR. The modeled shapes may still be available.
- Unknown endpoint constructs fail generation; unsupported waiter acceptors warn and fail the default generation policy. Bypassing warnings does not implement the missing behavior.
- Presigning requires compatible request preparation, authentication, and checksum handling. It is not universally available just because an operation appears in a model.

When extending the SDK, identify which contract is missing: model parsing, typed API generation, protocol encoding, endpoint lowering, runtime transport/authentication, or service orchestration. Add the behavior at that layer, regenerate affected services when needed, and use tests that reach the changed layer. Source generation, successful compilation, fixture conformance, and live service behavior are separate forms of evidence.
