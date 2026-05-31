// awsJson1_1 protocol surface for the union stress corpus.
// Each Echo* operation takes a union-bearing input and returns the
// same shape, with `@httpRequestTests` exercising one variant per
// fixture. The protocol-test runner auto-derives Crystal specs.
//
// Why awsJson1_1 only: the goal of this synthetic corpus is to
// regression-net the union refactor, not to re-cover protocol wire
// formats. The existing protocol-test bundles (query/ec2/restXml/
// restJson1) already exercise unions over their wire format, and
// Redshift's compile_check exercises the awsQuery list-of-union
// case on real specs. Adding a second synthetic service would
// require splitting the IDL into per-service JSON-AST files
// (codegen picks one service per spec); we can do that later if
// the refactor surfaces protocol-specific concerns.

$version: "2.0"
$operationInputSuffix: "Request"
$operationOutputSuffix: "Response"

namespace aws.protocoltests.unionstress

use aws.api#service
use aws.auth#sigv4
use aws.protocols#awsJson1_1
use smithy.test#httpRequestTests
use smithy.test#httpResponseTests

@service(sdkId: "UnionStress JSON")
@sigv4(name: "unionstress")
@awsJson1_1
@title("Union Stress JSON Test Service")
service UnionStressJson {
    version: "2024-01-01"
    operations: [
        EchoScalarVariants
        EchoAggregateVariants
        EchoEnumVariants
        EchoNestedVariants
        EchoRecursiveUnion
        EchoMutualA
        EchoTreeUnion
        EchoShadowedNames
        EchoCasingNames
        EchoRenamedVariants
        EchoSingleVariant
        EchoManyVariants
    ]
}

operation EchoScalarVariants {
    input := { value: ScalarVariants }
    output := { value: ScalarVariants }
}

operation EchoAggregateVariants {
    input := { value: AggregateVariants }
    output := { value: AggregateVariants }
}

operation EchoEnumVariants {
    input := { value: EnumVariants }
    output := { value: EnumVariants }
}

operation EchoNestedVariants {
    input := { value: NestedVariants }
    output := { value: NestedVariants }
}

operation EchoRecursiveUnion {
    input := { value: RecursiveUnion }
    output := { value: RecursiveUnion }
}

operation EchoMutualA {
    input := { value: MutualA }
    output := { value: MutualA }
}

operation EchoTreeUnion {
    input := { value: TreeUnion }
    output := { value: TreeUnion }
}

operation EchoShadowedNames {
    input := { value: ShadowedNames }
    output := { value: ShadowedNames }
}

operation EchoCasingNames {
    input := { value: CasingNames }
    output := { value: CasingNames }
}

operation EchoRenamedVariants {
    input := { value: RenamedVariants }
    output := { value: RenamedVariants }
}

operation EchoSingleVariant {
    input := { value: SingleVariant }
    output := { value: SingleVariant }
}

operation EchoManyVariants {
    input := { value: ManyVariants }
    output := { value: ManyVariants }
}

// ---- Request-side fixtures: one per variant category ----

apply EchoScalarVariants @httpRequestTests([
    {
        id: "JsonScalarString"
        documentation: "string variant in awsJson1_1"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"stringV":"hello"}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { stringV: "hello" } }
    }
    {
        id: "JsonScalarInt"
        documentation: "int variant in awsJson1_1"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"intV":42}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { intV: 42 } }
    }
    {
        id: "JsonScalarBool"
        documentation: "bool variant in awsJson1_1"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"boolV":true}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { boolV: true } }
    }
])

apply EchoAggregateVariants @httpRequestTests([
    {
        id: "JsonAggregateStringList"
        documentation: "List<String> variant"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"stringListV":["a","b","c"]}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { stringListV: ["a", "b", "c"] } }
    }
    {
        id: "JsonAggregateUnionList"
        documentation: "List<Union> variant — the recent codegen fix"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"unionListV":[{"stringV":"a"},{"intV":7}]}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { unionListV: [{ stringV: "a" }, { intV: 7 }] } }
    }
    {
        id: "JsonAggregateStructMap"
        documentation: "Map<String, Struct> variant"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"structMapV":{"k1":{"name":"x","count":1}}}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { structMapV: { k1: { name: "x", count: 1 } } } }
    }
])

apply EchoRecursiveUnion @httpRequestTests([
    {
        id: "JsonRecursive3Deep"
        documentation: "3-level recursive union"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"nested":{"nested":{"leaf":7}}}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { nested: { nested: { leaf: 7 } } } }
    }
])

apply EchoTreeUnion @httpRequestTests([
    {
        id: "JsonTreeLeaf"
        documentation: "Tree leaf only"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"leaf":42}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { leaf: 42 } }
    }
    {
        id: "JsonTreeBranchOfLeaves"
        documentation: "Tree with three leaf children (List<Union> recursion)"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"branch":{"children":[{"leaf":1},{"leaf":2},{"leaf":3}]}}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { branch: { children: [{ leaf: 1 }, { leaf: 2 }, { leaf: 3 }] } } }
    }
])

apply EchoShadowedNames @httpRequestTests([
    {
        id: "JsonShadowedTagVariant"
        documentation: "Variant `tag` targeting shape `Tag` — name shadow"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"tag":{"key":"k","value":"v"}}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { tag: { key: "k", value: "v" } } }
    }
])

apply EchoCasingNames @httpRequestTests([
    {
        id: "JsonCasingLakeFormation"
        documentation: "Variant `lakeFormation` — wire tag preserves casing"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"lakeFormation":"v"}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { lakeFormation: "v" } }
    }
])

apply EchoSingleVariant @httpRequestTests([
    {
        id: "JsonSingleVariantOnly"
        documentation: "Degenerate single-variant union"
        protocol: awsJson1_1
        method: "POST"
        uri: "/"
        body: """
            {"value":{"only":"x"}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { only: "x" } }
    }
])

// ---- Response-side fixtures: round-trip parity ----

apply EchoScalarVariants @httpResponseTests([
    {
        id: "JsonScalarStringResponse"
        documentation: "string variant — response parse"
        protocol: awsJson1_1
        code: 200
        body: """
            {"value":{"stringV":"hello"}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { stringV: "hello" } }
    }
])

apply EchoAggregateVariants @httpResponseTests([
    {
        id: "JsonAggregateUnionListResponse"
        documentation: "List<Union> — response parse"
        protocol: awsJson1_1
        code: 200
        body: """
            {"value":{"unionListV":[{"stringV":"a"},{"intV":7}]}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { unionListV: [{ stringV: "a" }, { intV: 7 }] } }
    }
])

apply EchoTreeUnion @httpResponseTests([
    {
        id: "JsonTreeBranchResponse"
        documentation: "Tree branch — response parse"
        protocol: awsJson1_1
        code: 200
        body: """
            {"value":{"branch":{"children":[{"leaf":1},{"leaf":2}]}}}"""
        bodyMediaType: "application/json"
        headers: { "Content-Type": "application/x-amz-json-1.1" }
        params: { value: { branch: { children: [{ leaf: 1 }, { leaf: 2 }] } } }
    }
])
