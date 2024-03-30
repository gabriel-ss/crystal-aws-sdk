# Third-party notices

This shard is distributed under `MIT OR 0BSD` (see `LICENSE-MIT` and
`LICENSE-0BSD`). It bundles third-party material from the following
projects; those files retain their own licenses.

## AWS Smithy service models — `api-models-aws/` submodule

- Upstream: https://github.com/aws/api-models-aws
- License: **Apache License 2.0**
- Copyright: Amazon.com, Inc. or its affiliates.

The models are consumed as a git submodule pinned to a specific
upstream commit. LICENSE and NOTICE ship inside the submodule; clone
this repo with `--recurse-submodules` to pull them.

## Smithy AWS protocol-test corpus — `vendor/protocol-tests/`

- Upstream: https://github.com/smithy-lang/smithy
- License: **Apache License 2.0**
- Copyright: Amazon.com, Inc. or its affiliates.

The `aws-protocoltests-*.json` and `smithy-protocoltests-*.json` files
are Smithy JSON-AST forms compiled from the upstream
`smithy-aws-protocol-tests` / `smithy-protocol-tests` /
`smithy-aws-traits` / `smithy-protocol-traits` / `smithy-validation-model`
Maven artifacts. The
upstream LICENSE and NOTICE are mirrored to
`vendor/protocol-tests/LICENSE` and `vendor/protocol-tests/NOTICE`;
`vendor/protocol-tests/build.sh` refreshes both files from the JAR's
`META-INF/` on every regeneration.

The `vendor/protocol-tests/unionstress/` and
`vendor/protocol-tests/rpcv2cbor-overlay/` subdirectories contain
`.smithy` files authored for this repo and are covered by this
project's own license.

## AWS signing test suite — `vendor/aws-signing-test-suite/`

- Upstream: https://github.com/awslabs/aws-c-auth (`tests/aws-signing-test-suite/v4a`)
- License: **Apache License 2.0**
- Copyright: Amazon.com, Inc. or its affiliates.

The SigV4a signing test cases, unmodified. The upstream LICENSE and
NOTICE are mirrored in the same directory.

## Project Wycheproof vectors — `vendor/wycheproof/`

- Upstream: https://github.com/C2SP/wycheproof (`testvectors_v1/ecdsa_secp256r1_sha256_test.json`)
- License: **Apache License 2.0**
- Copyright: Google LLC and the Project Wycheproof contributors.

The ECDSA P-256 / SHA-256 verification vectors, unmodified. The
upstream LICENSE is mirrored in the same directory.

## JMESPath compliance corpus — `vendor/jmespath-compliance/`

- Upstream: https://github.com/jmespath/jmespath.test
- License: **MIT**
- Copyright (c) 2013 James Saryerwinnie

The 24 JSON files are copied verbatim from the upstream `tests/`
directory. See `vendor/jmespath-compliance/LICENSE` and
`vendor/jmespath-compliance/README.md` for the license text and
refresh procedure.
