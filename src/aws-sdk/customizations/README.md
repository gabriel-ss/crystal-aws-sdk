# Customizations

Hand-written service-specific code that augments the codegened SDK
surface. The codegened directories (`src/aws-sdk/S3/`, `DynamoDB/`,
etc.) get wiped on every regen — anything here survives.

## Layout

One subdirectory per service. The subdirectory's entry-point file
shares the service name and `require`s every customization in the
subtree:

```
customizations/
└── s3/
    ├── s3.cr               # entry point — requires the rest
    └── transfer_manager.cr
```

(Only S3 ships a customization today — `transfer_manager.cr` for
multipart upload/download. The directory layout above is the
template every additional service would follow.)

The codegened `s3/s3.cr` aggregator automatically requires
`customizations/s3/s3.cr` when present (via the `{% if file_exists? %}`
guard the `ModuleWriter` emits). No manual wiring needed when adding
new customization files — drop them under the right subdirectory and
require them from the service entry point.

## Two shapes

Customizations come in two integration shapes:

**Codegen hook** — a customization that must slot into the codegened
class itself (a middleware injected at client construction, a
constructor override). Wired from the codegen writer. Used sparingly;
every hook is a special case in the writer. The S3 vhost path-strip
middleware (`core/middleware/s3_vhost.cr` + injection in
`rest_xml_client_writer.cr`) is the canonical example — its sole job
is reconciling the operation URI's `{Bucket}` label against the rule
set's choice to encode the bucket in the host.

**Composition** — a separate class that takes a Client and orchestrates
multiple operations. The codegened client stays oblivious. Users opt
in by constructing the helper:

```crystal
transfer = AWS::S3::TransferManager.new(client)
transfer.upload(io, bucket: "my-bucket", key: "big.bin")
```

The vast majority of customizations should be composition. Pure
Crystal that calls the public Client API — no special codegen
integration needed.

## Adding a customization

1. Decide composition vs codegen hook (composition unless the
   customization fundamentally changes request flow).
2. For composition: create the file under `customizations/<Service>/`,
   require it from `customizations/<Service>/<Service>.cr`. Done.
3. For codegen hook: add the integration to the writer that emits
   that service's client (mostly `rest_xml_client_writer.cr` /
   `rest_json_client_writer.cr`). Gate on the service identity
   (`endpoint_prefix == "s3"`, etc.) so it doesn't fire elsewhere.

## Endpoint customization

Smithy 2.0 ships an `endpointRuleSet` trait that fully describes
each service's endpoint logic (region inference, ARN routing,
partition lookup, etc.) as a JSON DSL with ~30 functions and
recursive if/then/else rules. `src/codegen/writers/endpoint_resolver_writer.cr`
lowers this trait per service at codegen time into a straight-line
`AWS::<Module>::Client.resolve_endpoint(config, endpoint_params,
static_endpoint_params) : ResolvedEndpoint` method — the runtime
has no interpreter, only the typed leaf functions in
`AWS::Endpoints::Builtins` (`aws_partition_typed`,
`aws_parse_arn_typed`, `parse_url_typed`, etc.).

The supporting infrastructure:

* **`EndpointResolver`** (`core/endpoint_resolver.cr`) — carries
  the ambient-override walk (`compute_endpoint_override`) shared
  between per-dispatch resolution, the `HostPools` anchor
  (`resolve_base`), and the endpoint-discovery gate
  (`endpoint_override?`). The rule-set evaluation itself lives
  on each service's codegen'd `Client.resolve_endpoint`.
* **Per-client `Config#endpoint_url`** — user-supplied override.
  Useful for LocalStack, MinIO, in-region proxies. The env-var
  hierarchy (`AWS_ENDPOINT_URL_<SERVICE>`, `AWS_ENDPOINT_URL`)
  feeds into this too.
* **Per-request endpoint params** — `smithy.rules#contextParam`-bound
  input members (S3 Bucket / Key, S3 Control AccessPointName /
  AccountId, Kinesis *ARN, DynamoDB ResourceArn, EventBridge / SES
  EndpointId, CloudFront KVS KvsARN) flow into the resolver per
  call. The rule set owns the routing — vhost, access-point ARN,
  accelerate, FIPS, dualstack, GovCloud — so almost no per-service
  middleware is needed for the endpoint shape itself.
* **Path-reconciliation middleware** — when the rule set's URL
  output overlaps the operation's `@http(uri:)` template (S3
  encodes the bucket in the host while the operation template
  still substitutes `{Bucket}` as the first path segment),
  `S3VhostMiddleware` strips the duplicated segment. Installed
  for S3 only via the `service_middlewares` slot on
  `Clients::RestXML`. Other services with similar templates would
  install their own analogue.

When a user hits an endpoint pattern the rule set doesn't model
(S3 Outposts ARN, multi-region S3 access point are the cases
currently outstanding), the path forward is a small middleware in
`customizations/<Service>/<feature>.cr` plus a codegen hook in
`rest_*_client_writer.cr`. Most services don't need this.
