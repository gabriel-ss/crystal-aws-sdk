$version: "2.0"

// Written for this repo, not upstream. Smithy's RPC v2 CBOR test
// service is protocol-agnostic and carries no AWS service traits; the
// SDK generator needs an `sdkId` and a signing scheme, so they are
// applied here, the way AWS's own CBOR test services declare them.
namespace smithy.protocoltests.rpcv2Cbor

apply RpcV2Protocol @aws.api#service(sdkId: "RpcV2 Protocol")

apply RpcV2Protocol @aws.auth#sigv4(name: "rpcv2protocol")
