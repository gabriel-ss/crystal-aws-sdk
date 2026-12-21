# Project Wycheproof vectors (ECDSA P-256 with SHA-256)

`ecdsa_secp256r1_sha256_test.json` is from
[C2SP/wycheproof](https://github.com/C2SP/wycheproof),
`testvectors_v1/`, at commit
`cb2308fa39a7451e03405ef4796d62dc9924d82d` (2026-12-14), unmodified.
`LICENSE` is that repository's (Apache License 2.0).

Each test has a public key, a message, a DER signature and whether it
must verify. `spec/core/p256_wycheproof_spec.cr` runs all of them.

To refresh, replace the file with the one from a newer commit and
update the commit above.
