# AWS signing test suite (SigV4a)

`v4a/` is the SigV4a signing test suite from
[awslabs/aws-c-auth](https://github.com/awslabs/aws-c-auth),
`tests/aws-signing-test-suite/v4a`, at commit
`24bae874ee6964b56f1ccc9aac6cae220f699907` (2026-12-16), unmodified.
`LICENSE` and `NOTICE` are that repository's (Apache License 2.0).

Each case has the request (`request.txt`), the signing context
(`context.json`: credentials, region, service, time), and the expected
canonical request and string to sign for header signing (`header-*`) and
presigning (`query-*`). `public-key.json` is the public key derived from
the context's credentials. ECDSA signatures differ from one signer to
another, so `*-signature.txt` holds one valid signature, to verify
rather than compare. Two cases, `get-vanilla-query-order-key` and
`get-vanilla-query-order-value`, have only `context.json` and
`request.txt`; aws-c-auth's own harness doesn't run them, and neither do
our specs.

To refresh, replace `v4a/` with the same directory from a newer commit
and update the commit above.
