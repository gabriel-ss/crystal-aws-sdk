# AWS SDK for Crystal

An unofficial AWS SDK for Crystal, with typed clients for hundreds of AWS services, including S3, DynamoDB, STS, SQS, Lambda, and Bedrock Runtime. The SDK handles credential discovery, retries, pagination, and streaming.

This is an independent open-source project. It is not made, endorsed, or supported by Amazon Web Services, so please report problems here and not to AWS Support.

Start with [your first request](#quick-start) or look up a [service client](#service-clients). For the generator and runtime internals, see the [design guide](DESIGN.md).

## Contents

- [Installation](#installation)
- [Quick start](#quick-start)
- [Configuring credentials and region](#configuring-credentials-and-region)
- [Making requests](#making-requests)
- [Pagination](#pagination)
- [Wait for a resource](#wait-for-a-resource)
- [Upload and download with S3](#upload-and-download-with-s3)
- [Presigned URLs and requests](#presigned-urls-and-requests)
- [Receive event streams](#receive-event-streams)
- [Configuration and reliability](#configuration-and-reliability)
- [Handle errors](#handle-errors)
- [Logging and monitoring](#logging-and-monitoring)
- [Test without AWS](#test-without-aws)
- [Support and limitations](#support-and-limitations)
- [License](#license)

## Installation

The SDK requires **Crystal 1.21.0 or later**. Add `aws-sdk` to your application's `shard.yml` and run `shards install`.

```yaml
dependencies:
  aws-sdk:
    github: gabriel-ss/crystal-aws-sdk
```

Require each service you use, for example `require "aws-sdk/s3"`. The bare `require "aws-sdk"` loads only the shared runtime.

## Quick start

To see which AWS identity you're using, save this AWS Security Token Service (STS) example as `identity.cr`.

```crystal
require "aws-sdk/sts"

sts = AWS::STS::Client.new
puts sts.get_caller_identity.arn!
```

If you already have credentials and a region configured, run the example as is. To use a named profile, set `AWS_PROFILE` first.

```sh
crystal run identity.cr
```

The program prints the caller's Amazon Resource Name (ARN). `Client.new` loads the default configuration, and `get_caller_identity` sends the request. The `arn!` reader raises `AWS::MissingRequiredFieldError` if the response omits the ARN. Use `arn` to handle `nil` yourself.

## Configuring credentials and region

By default, service clients call `AWS::Config.default` to discover the region and credentials independently. To supply both explicitly, use [`AWS::Config.new`](#explicit-credentials).

For example, to use the `dev` profile in `us-east-1`, set these variables before running your program.

```sh
export AWS_PROFILE=dev
export AWS_REGION=us-east-1
```

If you also set `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`, those credentials take precedence over `AWS_PROFILE`. For temporary credentials, include `AWS_SESSION_TOKEN`.

### The default discovery chain

`AWS::Config.default` resolves credentials from these sources, in order:

1. Environment credentials from `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and, for temporary credentials, `AWS_SESSION_TOKEN`.
2. Web identity from `AWS_WEB_IDENTITY_TOKEN_FILE` and `AWS_ROLE_ARN`, with optional `AWS_ROLE_SESSION_NAME`.
3. The selected profile in `~/.aws/credentials` and `~/.aws/config`.
4. ECS / container credentials.
5. EC2 instance metadata (IMDSv2). Set `AWS_EC2_METADATA_DISABLED=true` to skip.

The SDK looks for a region in `AWS_REGION`, `AWS_DEFAULT_REGION`, the selected profile, then EC2 metadata. If none supplies a region, `AWS::Config.default` raises `AWS::RegionResolver::RegionNotFoundError` unless you provide a fallback.

```crystal
config = AWS::Config.default(fallback_region: "us-east-1")
```

The profile name comes from `AWS_PROFILE`, then `AWS_DEFAULT_PROFILE`, then `default`. Override the file locations with `AWS_SHARED_CREDENTIALS_FILE` and `AWS_CONFIG_FILE`.

### Reusing a config across clients

Share a configuration across clients that use the same region and credentials.

```crystal
require "aws-sdk/s3"
require "aws-sdk/dynamodb"

config = AWS::Config.for_profile("dev")
s3 = AWS::S3::Client.new(config)
dynamodb = AWS::DynamoDB::Client.new(config)
```

Passing a profile name to `AWS::Config.for_profile(name)` or `AWS::Config.default(profile: name)` skips the first two steps of the credential chain. Use `for_profile` when the named profile must supply the credentials. In both cases, `AWS_REGION` and `AWS_DEFAULT_REGION` still take precedence over the profile's region.

### SSO, assumed roles, and MFA

The SDK reads the SSO token cache written by `aws sso login`. Both modern `sso_session` profiles and legacy inline SSO profiles are supported. Modern sessions can refresh their cached OIDC token while refresh material remains valid; otherwise log in again through the AWS CLI.

An assumed-role profile in `~/.aws/config`:

```ini
[profile app]
region = us-east-1
role_arn = arn:aws:iam::123456789012:role/MyAppRole
source_profile = dev
role_session_name = crystal-app
```

Use it with `AWS::Config.for_profile("app")`; the SDK obtains and refreshes the role's temporary credentials on demand. `external_id`, session duration, and MFA are also supported. For MFA profiles, pass a `before_refresh` callback that supplies a fresh code on each refresh:

```crystal
config = AWS::Config.for_profile("mfa-prod", before_refresh: ->(cred : AWS::Auth::AssumeRoleCredentials) {
  print "MFA code: "
  cred.mfa_token_code = gets.not_nil!.chomp
})
```

For explicit role configuration in code, use `AWS::Auth::AssumeRoleCredentials` directly; its constructor accepts `source_credential_provider`, `role_arn`, `region`, and optional session, policy, external ID, and MFA settings. Cached credentials can be invalidated with `config.invalidate_credentials!`.

### credential_process

The SDK runs `credential_process` through the platform shell (`/bin/sh -c` on POSIX, `cmd.exe /c` on Windows). Helpers inherit stdin and stderr so they can prompt for MFA codes or passphrases. Reserve stdout for the credentials JSON.

### Explicit credentials

When you already have keys in hand and don't want any environment discovery:

```crystal
config = AWS::Config.new(
  region: "us-east-1",
  credentials_provider: AWS::CredentialsResolver.static(
    ENV["AWS_ACCESS_KEY_ID"],
    ENV["AWS_SECRET_ACCESS_KEY"],
    ENV["AWS_SESSION_TOKEN"]?,
  ),
)
```

`AWS::Config.new` requires both `region` and `credentials_provider`. Other settings, such as [endpoint overrides](#endpoint-overrides), can still come from the environment.

### Bearer tokens

Services that accept bearer authentication use `AWS::Auth::StaticBearerToken` or an SSO bearer provider. For a service supporting both SigV4 and bearer, select bearer explicitly:

```crystal
require "aws-sdk/bedrockruntime"

config = AWS::Config.new(
  region: "us-east-1",
  credentials_provider: AWS::Auth::AnonymousCredentials.new,
  bearer_token_provider: AWS::Auth::StaticBearerToken.new(ENV["BEDROCK_TOKEN"]),
  auth_scheme_preference: ["httpBearerAuth"],
)
bedrock = AWS::BedrockRuntime::Client.new(config)
```

The service-specific environment variable `AWS_BEARER_TOKEN_BEDROCK` also supplies a token and prefers bearer authentication for Bedrock clients. Simply adding a bearer provider alongside a SigV4 credential provider does not automatically switch a dual-auth service to bearer.

## Making requests

### Service clients

Each service has its own require path and namespace. For services beyond this table, look up the lowercase entry point in [`src/aws-sdk/`](src/aws-sdk). For example, [`kinesis.cr`](src/aws-sdk/kinesis.cr) loads with `require "aws-sdk/kinesis"`.

| Service         | Require                  | Client                        |
| --------------- | ------------------------ | ----------------------------- |
| S3              | `aws-sdk/s3`             | `AWS::S3::Client`             |
| DynamoDB        | `aws-sdk/dynamodb`       | `AWS::DynamoDB::Client`       |
| STS             | `aws-sdk/sts`            | `AWS::STS::Client`            |
| SQS             | `aws-sdk/sqs`            | `AWS::SQS::Client`            |
| SNS             | `aws-sdk/sns`            | `AWS::SNS::Client`            |
| Lambda          | `aws-sdk/lambda`         | `AWS::Lambda::Client`         |
| EC2             | `aws-sdk/ec2`            | `AWS::EC2::Client`            |
| CloudWatch Logs | `aws-sdk/cloudwatchlogs` | `AWS::CloudWatchLogs::Client` |
| Bedrock Runtime | `aws-sdk/bedrockruntime` | `AWS::BedrockRuntime::Client` |
| Secrets Manager | `aws-sdk/secretsmanager` | `AWS::SecretsManager::Client` |

### Client lifecycle

Each client maintains its own connection pools. In a long-running application, create a client per service and reuse it across requests. Call `close` when you're finished. A closed client cannot be reused.

```crystal
require "aws-sdk/sts"

sts = AWS::STS::Client.new
begin
  identity = sts.get_caller_identity
  puts "Account: #{identity.account!}"
  puts "Identity: #{identity.arn!}"
ensure
  sts.close
end
```

Replace example resource names with your own and make sure your AWS identity has the necessary permissions. The shorter examples below omit client cleanup for brevity.

### Keyword and typed request forms

Operations use `snake_case` methods. Pass keyword arguments for short calls, or construct a typed request when you want to build, reuse, or inspect it:

```crystal
require "aws-sdk/s3"

s3 = AWS::S3::Client.new

# Keyword form.
s3.head_object(bucket: "my-bucket", key: "hello.txt")

# Equivalent request-object form.
request = AWS::S3::HeadObjectRequest.new(
  bucket: "my-bucket",
  key: "hello.txt",
)
response = s3.head_object(request)
puts response.content_length
```

Request objects have writable fields. Required inputs are checked before dispatch by default; `request.validate!` also checks them explicitly. Disabling `validate_input` does not remove requirements needed to construct a valid URL or request.

### Idempotency tokens

For operations with an idempotency token such as `client_token`, the SDK fills a `nil` token just before sending the request. It keeps any token you supply.

If your application retries the same operation, reuse the request object or pass the same token so the service can recognize the retry. For a new operation, create a fresh request or set the token back to `nil` so the SDK generates a new one.

### Reading responses

Response fields are nilable, including fields the service normally promises to return. Use `response.field` to handle absence yourself, or `response.field!` to require a value. The latter raises `AWS::MissingRequiredFieldError` with the shape and field name if absent.

Enums accept the generated enum or a raw string. For example, S3's `storage_class` accepts `AWS::S3::StorageClass::Standard` or `"STANDARD"`. Unknown enum values received from AWS remain strings, so handle both types when branching on responses.

### Union types

A union represents one of several possible variants. Each union exposes named constructors and typed readers derived from the service's API model, with the same conventions across services.

For example, DynamoDB's `AttributeValue` union has constructors such as `s`, `n`, and `bool`. Their argument types follow the model: `n` takes a decimal string, while `b` takes `Bytes`.

```crystal
require "aws-sdk/dynamodb"

alias AV = AWS::DynamoDB::AttributeValue

dynamodb = AWS::DynamoDB::Client.new
dynamodb.put_item(
  table_name: "users",
  item: {
    "id"     => AV.s("user-123"),
    "name"   => AV.s("Ada"),
    "visits" => AV.n("3"),
    "active" => AV.bool(true),
  },
)

response = dynamodb.get_item(
  table_name: "users",
  key: {"id" => AV.s("user-123")},
)
if item = response.item
  puts item["name"].as_s
end
```

For each variant, union values expose paired readers: `as_<variant>` returns the payload or raises `TypeCastError` on a mismatch, and `as_<variant>?` returns `nil` on a mismatch. In this example, those readers include `as_s` and `as_s?`. You can also match the variant class, such as `AV::Variants::S`, and read its `.value`.

Unknown union members deserialize as the union's `Unknown` variant. Handle that case when matching responses; unknown variants cannot be serialized back into requests.

### JSON-like documents

APIs with flexible document fields use `AWS::Document`:

```crystal
document = AWS::Document.from({"temperature" => 0.7, "stop" => ["END"]})
puts document["stop"][0].as_s
```

It supports hashes, arrays, named tuples, scalars, `from_json`, `to_json`, indexing, `dig`, and familiar typed readers. `AWS::Document.from(json_any)` and `document.to_any` bridge to `JSON::Any`. Numbers beyond lossless machine precision are preserved as `AWS::Document::Number`; inspect `raw_number` when exact digits matter. `to_any` raises if a number has no lossless `JSON::Any` representation.

## Pagination

A normal operation returns one page. Use `<operation>_pages` to fetch subsequent pages automatically:

```crystal
require "aws-sdk/dynamodb"

dynamodb = AWS::DynamoDB::Client.new
dynamodb.list_tables_pages(limit: 25).each do |page|
  page.table_names.try &.each { |name| puts name }
end

# Flatten the pages into individual results.
dynamodb.list_tables_each_item(limit: 25).each do |name|
  puts name
end
```

These methods return lazy Crystal iterators: requests happen as you iterate. Break early to stop fetching; call `to_a` only when you want to collect every result. A page-size argument such as `limit` limits each request, not the total number of results.

Helpers exist for operations with pagination support. `_each_item` is available when the SDK can identify a single result collection; for operations returning multiple collections in one response, use `_pages` and choose the response field yourself. S3's `list_objects_v2` is an example — with a delimiter set, each page carries both `contents` (objects) and `common_prefixes` (pseudo-directories):

```crystal
s3.list_objects_v2_pages(bucket: "my-bucket", delimiter: "/").each do |page|
  page.common_prefixes.try &.each { |cp| puts "dir/  #{cp.prefix}" }
  page.contents.try &.each { |obj| puts "file  #{obj.key}" }
end
```

Request objects are accepted by both helper forms.

## Wait for a resource

Waiters poll until a resource reaches a requested state, such as a DynamoDB table becoming available or an S3 object existing:

```crystal
require "aws-sdk/s3"

s3 = AWS::S3::Client.new
s3.wait_until_object_exists(
  bucket: "my-bucket",
  key: "hello.txt",
  max_wait: 2.minutes,
  max_attempts: 20,
)
```

`max_wait` is required. `max_attempts` limits polls, independently of retries within each request. Successful waiters return the operation response where available; waiters that succeed on an error, such as “bucket no longer exists,” can return `nil`.

On failure, `AWS::Waiters::WaiterFailed` includes `reason`, `attempts`, `elapsed`, and an underlying `cause` when available. Look for `wait_until_` methods in your service's client.

## Upload and download with S3

### Upload a string or file

```crystal
require "aws-sdk/s3"

s3 = AWS::S3::Client.new
s3.put_object(
  bucket: "my-bucket",
  key: "hello.txt",
  body: IO::Memory.new("Hello from Crystal!"),
  content_type: "text/plain",
)

File.open("report.pdf", "rb") do |file|
  s3.put_object(
    bucket: "my-bucket",
    key: "reports/report.pdf",
    body: file,
    content_type: "application/pdf",
  )
end
```

Streaming upload bodies use `IO`. A `PutObjectRequest` also accepts `String` and `Bytes` through its `body=` setter. File and memory bodies can be replayed on retries; keep a file's contents stable during the upload. `AWS::Core::RetryableFileBody.new(path)` is an alternative file wrapper. Arbitrary one-shot IOs cannot always be retried, and operations requiring a known length need a size-aware body or an explicit `content_length`.

### Stream a download to disk

```crystal
s3.get_object(bucket: "my-bucket", key: "reports/report.pdf") do |response|
  File.open("downloaded.pdf", "wb") do |file|
    IO.copy(response.body!, file)
  end
end
```

Consume a streamed response body inside its block. The connection belongs to the SDK and is released when the block finishes. Once your block starts consuming a response, the SDK does not replay it on a retry.

Calling `get_object` **without a block** buffers the whole body in memory. For a small object where you want an explicit memory limit:

```crystal
response = s3.get_object_buffered(
  AWS::S3::GetObjectRequest.new(bucket: "my-bucket", key: "hello.txt"),
  max_bytes: 1_048_576_u64,
)
puts response.body!.gets_to_end
```

Exceeding the limit raises `AWS::S3::OversizeBufferedResponse`. Omitting `max_bytes` removes the cap.

### Multipart uploads

Use `TransferManager` to split a large upload into parts and upload them concurrently:

```crystal
transfer = AWS::S3::TransferManager.new(s3)
File.open("archive.tar", "rb") do |file|
  etag = transfer.upload(
    file,
    bucket: "my-bucket",
    key: "backups/archive.tar",
    content_type: "application/x-tar",
  )
  puts etag
end
```

Defaults are 8 MiB parts, four workers, and CRC32C part checksums. Customize `part_size` and `concurrency` on the manager; `upload` accepts `metadata` and `checksum_algorithm` (`CRC32`, `CRC32C`, `SHA1`, `SHA256`, or `nil`). The minimum part size is 5 MiB. The manager increases part size for sufficiently large size-aware sources and attempts to abort the multipart upload if it fails. It returns the completed object's ETag. Use ordinary `put_object` for small uploads.

### S3 endpoints and integrity

#### Routing modes

The SDK chooses an S3 endpoint based on the bucket name or ARN and these configuration settings.

| Config field                      | Effect                                                                                                                                      |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `force_path_style`                | Put the bucket name in the path (`endpoint/<bucket>/<key>`). Useful for local emulators and bucket names containing dots.                   |
| `use_accelerate`                  | Route eligible bucket operations through `s3-accelerate.amazonaws.com`. Service operations such as `list_buckets` use the default endpoint. |
| `use_arn_region`                  | Unset or `true`, a cross-region access point ARN uses the region it names. Set `false` to reject one that differs from the client's.        |
| `disable_s3_express_session_auth` | Skip the S3 Express `CreateSession` exchange and sign directory bucket requests with standard SigV4 credentials.                            |

Pass an access-point ARN as `bucket` to use ARN-based routing. Endpoint resolution covers commercial, China, and GovCloud partitions.

#### Regional vs legacy endpoints

S3 in `us-east-1` and STS both default to their regional endpoints (`s3.us-east-1.amazonaws.com`, `sts.<region>.amazonaws.com`). Opt back into the legacy partition-global endpoints when interoperating with older callers or signing fixtures that hardcode them:

```crystal
config = AWS::Config.default.with(
  s3_us_east_1_regional_endpoint: AWS::Config::RegionalEndpointMode::Legacy, # → s3.amazonaws.com
  sts_regional_endpoints: AWS::Config::RegionalEndpointMode::Legacy,         # → sts.amazonaws.com, signed in us-east-1
)
```

Environment forms: `AWS_S3_US_EAST_1_REGIONAL_ENDPOINT`, `AWS_STS_REGIONAL_ENDPOINTS` (accept `"regional"` / `"legacy"`, case-insensitive). Non-`us-east-1` S3 regions and non-STS services ignore these fields.

#### Checksums

Both checksum settings default to `AWS::Config::ChecksumPolicy::WhenSupported`. To limit automatic checksums, set either option to `AWS::Config::ChecksumPolicy::WhenRequired`.

| Setting                        | `WhenSupported`                                                     | `WhenRequired`                                                                    |
| ------------------------------ | ------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| `request_checksum_calculation` | Calculate a checksum for supported uploads, using CRC32 by default. | Calculate one when the operation requires it or you specify `checksum_algorithm`. |
| `response_checksum_validation` | Request and verify a supported checksum when available.             | Verify a supported checksum only when you pass `checksum_mode: "ENABLED"`.        |

Streamed response validation completes when the body reaches EOF; a partial read cannot establish full-body integrity. The SDK also validates SQS message MD5 digests and DynamoDB response CRC32 checksums where the service returns them.

Supported S3 response algorithms: CRC64NVME, CRC32C, CRC32, SHA1, SHA256. Multipart composite checksums are not validated as whole-object digests. XXHASH64, XXHASH3, and XXHASH128 are not implemented — a response using only one of those is returned without checksum verification.

## Presigned URLs and requests

Enable presigning explicitly for the service:

```crystal
require "aws-sdk/s3"
require "aws-sdk/presigner"

enable_presigning_for AWS::S3

s3 = AWS::S3::Client.new
url = s3.presign_get_object(bucket: "my-bucket", key: "hello.txt").for(15.minutes)
puts url
```

For operations that require headers, use `.request` and send its method, URI, and signed headers together:

```crystal
signed = s3.presign_put_object(
  bucket: "my-bucket",
  key: "hello.txt",
  content_type: "text/plain",
).request(15.minutes)

HTTP::Client.exec(
  signed.method,
  signed.uri.to_s,
  headers: signed.signed_headers,
  body: "Hello from a presigned upload!",
)
```

Expiry must be between one second and seven days; temporary credentials can shorten the effective lifetime. Treat the URL as an access token for the signed operation. Credential refresh or S3 Express session acquisition may require network calls while presigning.

The opt-in macro also supports services using REST JSON, REST XML, AWS Query, and EC2 Query protocols. Support for an operation depends on its request form and authentication; a signed URL alone does not carry a required body or headers. AWS JSON 1.0/1.1 clients do not support this generic presigning macro. Setting `checksum_algorithm` on a presigned upload raises `AWS::PresignChecksumNotSupportedError`; the presigner cannot generate streaming checksum trailers for the eventual uploader.

Both `.for` and `.request` accept `at`, `signing_region`, `signing_service`, and `credentials` overrides. For a manually constructed request, [AWS::Core::SigV4Signer](src/aws-sdk/core/sigv4_signer.cr) exposes `presigned_url`; you supply the correct endpoint, method, headers, and payload hash. S3 presigned POST forms (policy documents plus form fields) are not provided.

## Receive event streams

Supported event-stream responses yield typed events while the request block is open. For example, Lambda response streaming:

```crystal
require "aws-sdk/lambda"

lambda_client = AWS::Lambda::Client.new
lambda_client.invoke_with_response_stream(function_name: "my-function") do |response|
  response.event_stream!.each do |event|
    case event
    when AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk
      STDOUT.write(event.value.payload!)
    when AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete
      STDERR.puts event.value.error_details if event.value.error_code
    when AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown
      # A future event type: choose how your application should handle it.
    end
  end
end
```

Other supported examples include Bedrock response streams, CloudWatch Logs live tail, and S3 Select event streams. Stream field names and event variants depend on the operation. Iterate inside the block and handle errors around the whole call: failures can arrive after earlier events have been delivered. HTTP/2 and bidirectional event-stream operations are not available.

## Configuration and reliability

Use `.with` to copy an existing configuration with selected overrides:

```crystal
config = AWS::Config.default.with(
  max_attempts: 4,
  retry_mode: AWS::Config::RetryMode::Standard,
  api_call_attempt_timeout: 10.seconds,
  api_call_timeout: 30.seconds,
  http: AWS::Config::HTTP.new(
    connect_timeout: 5.seconds,
    read_timeout: 10.seconds,
    write_timeout: 10.seconds,
    pool_size: 20,
  ),
)
```

Config fields with a fixed set of allowed values are typed as enums under `AWS::Config` — `RetryMode`, `ChecksumPolicy`, `AccountIdEndpointMode`, `RegionalEndpointMode`. A typo becomes a compile error rather than a runtime `AWS::Error`, and IDEs surface the variant list on completion. Environment variables and profile keys accept the corresponding strings (case-insensitive) and are parsed into the enum at load time.

| Setting                                  | Default / behavior                                                                                      |
| ---------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| `max_attempts`                           | 3 total attempts, including the initial request; use 1 to disable retries.                              |
| `retry_mode`                             | `RetryMode::Standard`; `Adaptive` adds client-side rate limiting. Legacy retry mode is not implemented. |
| `api_call_attempt_timeout`               | Unset; bounds one attempt, which may be retried.                                                        |
| `api_call_timeout`                       | Unset; bounds the whole operation, including retries and backoff.                                       |
| HTTP connect/read/write timeouts         | 60 seconds each; these are separate from whole-operation deadlines.                                     |
| `http.pool_size` / `http.idle_pool_size` | 10 each, per destination host.                                                                          |
| `http.checkout_timeout`                  | 5 seconds waiting for a pooled connection.                                                              |
| `http.idle_timeout`                      | 12 seconds before an idle connection expires.                                                           |
| `validate_input`                         | `true`.                                                                                                 |
| `use_fips` / `use_dualstack`             | `false`; select supported FIPS or dual-stack endpoints.                                                 |

Retries handle eligible transient failures and throttling with backoff and jitter. A shared retry quota can stop retries early during sustained failures; the final service or transport error reaches the caller. Explicit retry settings override `AWS_MAX_ATTEMPTS` / `AWS_RETRY_MODE`, which override the profile's `max_attempts` / `retry_mode`. Retrying also depends on whether the body can be replayed and whether a streamed response has already been delivered.

To verify endpoints against your own CA certificates (a TLS-intercepting proxy, a private endpoint, a local emulator), point `http.ca_bundle`, `AWS_CA_BUNDLE`, or the profile's `ca_bundle` at a PEM file, in that order of precedence. As in the other AWS SDKs, the bundle replaces the system trust store, and it also applies to credential calls (STS, SSO, container credentials).

Further options in [AWS::Config](src/aws-sdk/core/config.cr) include custom TLS through `http.tls`, account-based endpoint routing (`account_id`, `account_id_endpoint_mode`), endpoint discovery (`endpoint_discovery_enabled`), and automatic request compression for supported operations (`disable_request_compression`, `request_min_compression_size_bytes`). FIPS, dual-stack, checksum, discovery, and compression settings also have environment/profile forms documented there.

### Tuning retries, timeouts, and connection pools

- **Pool saturation.** If you see `AWS::PoolCheckoutTimeoutError`, reduce concurrent calls or increase `http.pool_size` for the expected concurrency per host. `http.idle_pool_size` controls how many idle connections the client keeps.
- **Slow requests.** Set `api_call_attempt_timeout` to let the SDK retry a slow attempt. Set `api_call_timeout` to bound all attempts and backoff. For streaming responses, both deadlines end when the SDK hands the response to your block. Socket read timeouts still apply.
- **Frequent throttling.** `AWS::Config::RetryMode::Adaptive` slows requests across the client when AWS throttles calls. Use separate clients for resources that should have independent rate limits.
- **Interactive calls.** Lower `max_attempts` to `2` for a single retry or `1` to disable retries.
- **Diagnosing latency.** Compare `duration` with `pool_wait` in an [`on_response` hook](#logging-and-monitoring) to see how much time the request spent waiting for a connection.

### Endpoint overrides

For a local emulator (AWS Emulator, LocalStack) or another compatible service, supply an endpoint and appropriate local credentials:

```crystal
require "aws-sdk/s3"

config = AWS::Config.new(
  region: "us-east-1",
  credentials_provider: AWS::CredentialsResolver.static("test", "test"),
  endpoint_url: "http://localhost:4566",
  force_path_style: true,
)
s3 = AWS::S3::Client.new(config)
```

The SDK resolves an override from the first source that returns a value:

1. `endpoint_url:` passed to `AWS::Config.new` (code override — always wins).
2. Service-specific environment variable, e.g. `AWS_ENDPOINT_URL_S3`.
3. Generic environment variable `AWS_ENDPOINT_URL`.
4. Service-specific profile endpoint, via a `[services <name>]` section referenced by the active profile.
5. Profile-wide `endpoint_url` setting.

An endpoint can include a path prefix, which is prepended to operation paths — useful for a proxy that mounts AWS under `/aws/`. `AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=true` (or the profile-level `ignore_configured_endpoint_urls = true`) skips every ambient source in the chain, but the code override (#1) still wins. `disable_host_prefix_injection: true` skips the modeled hostname prefixes some operations require — set it for endpoints that can't route by subdomain.

## Handle errors

Rescue a modeled service error when your application has specific recovery behavior, then use broader SDK errors for reporting:

```crystal
begin
  s3.get_object(bucket: "my-bucket", key: "hello.txt") do |response|
    puts response.body!.gets_to_end
  end
rescue ex : AWS::S3::NoSuchKey
  STDERR.puts "The object does not exist."
rescue ex : AWS::ServiceError
  STDERR.puts "AWS #{ex.aws_error_code}: #{ex.message}"
  STDERR.puts "Request ID: #{ex.aws_request_id}"
rescue ex : AWS::Error
  STDERR.puts "SDK error: #{ex.message}"
end
```

Service errors provide `http_status_code`, `aws_error_code`, `aws_request_id`, and `raw_body` when available; S3 errors can also provide `aws_extended_request_id`. Modeled exceptions expose service-specific error fields through their typed `payload`. `retryable?` and `throttling?` help classify a failure. The SDK has already applied its configured retries before a final failure reaches you.

Other useful errors include `AWS::NetworkError`, `AWS::TimeoutError`, `AWS::OperationTimeoutError`, `AWS::PoolCheckoutTimeoutError`, `AWS::ChecksumMismatchError`, and `AWS::MissingRequiredFieldError`. They inherit from `AWS::Error`. Inspect `cause` for an underlying transport or parsing error.

`OperationTimeoutError` exposes `level` (`Attempt` or `Operation`), `deadline`, and `elapsed` to distinguish an attempt deadline from an overall operation deadline.

`PoolCheckoutTimeoutError` means the client waited longer than `http.checkout_timeout` for a free connection. Handle pool saturation separately from an operation deadline.

```crystal
begin
  s3.get_object(bucket: "my-bucket", key: "hot-key")
rescue ex : AWS::PoolCheckoutTimeoutError
  STDERR.puts "Pool saturated — raise http.pool_size or lower concurrency."
rescue ex : AWS::OperationTimeoutError
  STDERR.puts "Operation exceeded its deadline (#{ex.level}: #{ex.elapsed})."
end
```

## Logging and monitoring

The SDK uses Crystal's `Log` with `AWS::Log` and service-specific log sources. To wire telemetry once for every client in the process — including clients constructed by code you don't control — register process-global hooks at boot:

```crystal
AWS::Observability.on_response do |event|
  puts "#{event.service} #{event.operation}: HTTP #{event.response.status_code} in #{event.duration.total_milliseconds} ms"
end
```

Registration is additive (each call appends a subscriber) and late-bound: hooks apply to clients built before or after the registration. Per-config hooks layer on top:

```crystal
config = AWS::Config.default.with(
  on_response: ->(event : AWS::Observability::ResponseEvent) {
    puts "extra per-client hook"
    nil
  },
)
```

A config's hook slots accept a single proc or an array, and resolve against the globals per event: `nil` (the default) fires just the global hooks, a non-empty list fires the globals first and then the config's own, and an explicit empty array opts that client out of process-wide telemetry entirely.

`on_request`, `on_response`, and `on_error` run per wire attempt; `attempt` starts at zero. `on_response` includes HTTP error statuses, while `on_error` reports transport failures. Response/error events include duration and, when available, time waiting for a connection (`pool_wait`). A hook that raises is swallowed (logged at warn level) without affecting the request or the other subscribers.

Hook requests carry real headers. Before logging them, use `AWS::Observability.redact_headers(event.request.headers)`; you can supply additional header names to redact. Avoid recording credentials, tokens, or application payloads unintentionally. Generated sensitive fields are redacted from their diagnostic representations.

For visibility into newly introduced AWS values, `AWS::Core::ForwardCompat.on_unknown_enum_value` reports enum fallbacks and `on_unknown_union_serialize` reports attempts to serialize unsupported union variants.

## Test without AWS

Require `aws-sdk/testing` in your specs to stub operations on the real client classes:

```crystal
require "spec"
require "aws-sdk/sts"
require "aws-sdk/testing"

describe "caller identity" do
  before_each { AWS::Testing.reset_all_stubs }
  after_each { AWS::Testing.reset_all_stubs }

  it "returns the account" do
    AWS::STS::Client.stub_get_caller_identity do |_input|
      AWS::STS::GetCallerIdentityResponse.new(
        account: "123456789012",
        arn: "arn:aws:iam::123456789012:user/test",
        user_id: "test-user",
      )
    end

    client = AWS::STS::Client.new(AWS::Testing.config)
    begin
      client.get_caller_identity.account.should eq("123456789012")
      AWS::STS::Client.get_caller_identity_calls.size.should eq(1)
    ensure
      client.close
    end
  end
end
```

`AWS::Testing.config` supplies test credentials and a region without credential discovery. Stubs are class-wide, so they intercept calls from client instances constructed inside application code too. Operations with inputs expose `<operation>_calls`; genuinely input-free operations expose `<operation>_call_count`. Stub blocks can raise service errors to exercise failure paths.

Unstubbed operations raise `AWS::Testing::UnstubbedOperationError` by default. For tests that intentionally exercise HTTP, opt into `allow_unstubbed_calls` on an instance, a client class, or `AWS::Testing`; the more specific setting wins. Stubbed operations continue to use their stubs.

Use `Client.reset_stubs` for one service or `AWS::Testing.reset_all_stubs` between examples. Stubs are shared within the process, so tests must coordinate changes to them. Streaming response stubs can return responses backed by `IO::Memory` or in-memory event iterators. Keep the testing require out of production builds.

## Support and limitations

- This is an early-version SDK. Check that the specific operations you need are present; a service entry point alone does not promise every AWS feature.
- The transport supports HTTP/1.1. Clients omit operations that require HTTP/2, including bidirectional event streams and Kinesis `SubscribeToShard`. Event streams over Smithy RPC v2 CBOR are also unsupported. Input and output types may still exist for omitted operations.
- Profiles using `login_session` from `aws login` are unsupported. SSO, process credentials, static keys, web identity, and role profiles are available alternatives.
- One-shot upload bodies, partially consumed response bodies, and event streams need application-level recovery after consumption begins. Prefer files or memory bodies when an upload must be retryable.

For concrete usage examples beyond this guide, browse the [service specs](spec), particularly [S3](spec/s3), [DynamoDB](spec/dynamodb), and [STS](spec/sts).

## License

Dual-licensed under [MIT](LICENSE-MIT) or [0BSD](LICENSE-0BSD), at your option. See [third-party notices](THIRD_PARTY_NOTICES.md) for AWS model and documentation attribution.

"AWS" and "Amazon Web Services" are trademarks of Amazon.com, Inc. or its affiliates, used here only to say what the SDK works with.
