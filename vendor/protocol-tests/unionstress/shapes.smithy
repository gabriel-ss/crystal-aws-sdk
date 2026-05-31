// Synthetic Smithy shapes designed to strain the union codegen.
// Each union targets one category of edge-case the AWS service
// corpus surfaces (variant target kinds, recursion, name shadows,
// casing, per-variant traits). The shapes are protocol-agnostic;
// per-protocol service definitions in main-*.smithy reuse them.

$version: "2.0"

namespace aws.protocoltests.unionstress

// ============================================================
// A. Variant target-kind matrix
// ============================================================

// One variant per primitive Smithy scalar — catches per-scalar
// reader/writer overload gaps.
union ScalarVariants {
    stringV: String
    intV: Integer
    longV: Long
    shortV: Short
    byteV: Byte
    floatV: Float
    doubleV: Double
    boolV: Boolean
    bytesV: Blob
    timeV: Timestamp
}

// Aggregate-target variants: list, map, and the headline
// list<union> case our recent encoder fix unblocked.
union AggregateVariants {
    stringListV: StringList
    structListV: StructList
    unionListV: NestedScalarList
    stringMapV: StringMap
    structMapV: StructMap
}

list StringList { member: String }
list StructList { member: SimpleStruct }
list NestedScalarList { member: ScalarVariants }
map StringMap { key: String, value: String }
map StructMap { key: String, value: SimpleStruct }

structure SimpleStruct {
    name: String
    count: Integer
}

// Enum + intEnum variants — enum-targeting unions render as
// `Union(EnumType, ::String)` today; exercises that path.
union EnumVariants {
    colorV: ColorEnum
    priorityV: PriorityIntEnum
}

enum ColorEnum {
    RED
    GREEN
    BLUE
}

intEnum PriorityIntEnum {
    LOW = 1
    HIGH = 2
}

// Variant targeting another union — recursive type composition
// without explicit self-reference. Catches dispatcher routing
// when a union member is itself a union.
union NestedVariants {
    structV: SimpleStruct
    innerUnionV: ScalarVariants
}

// ============================================================
// B. Recursion
// ============================================================

// Direct self-reference. Smallest possible recursive union.
union RecursiveUnion {
    leaf: Integer
    nested: RecursiveUnion
}

// Mutual recursion across two unions — the codegen has to
// emit forward declarations correctly for either order of
// file load.
union MutualA {
    goB: MutualB
    terminal: String
}

union MutualB {
    goA: MutualA
    terminal: String
}

// Recursion through a list. Closer to how real AWS specs
// (Glue/QuickSight expression trees) shape recursive logic.
union TreeUnion {
    leaf: Integer
    branch: TreeBranch
}

structure TreeBranch {
    children: TreeUnionList
}

list TreeUnionList { member: TreeUnion }

// ============================================================
// C. Naming edge cases
// ============================================================

// Variant whose target shape has the same name as the variant.
// Today's codegen guards this with `absolute_type()` in
// `emit_variant_from_xml`; this shape pins the contract.
union ShadowedNames {
    tag: Tag
    other: String
}

structure Tag {
    key: String
    value: String
}

// Variants using lowerCamelCase that current codegen mangles
// (`lakeFormation` → `Lakeformation`). Post-rewrite contract:
// `LakeFormation`.
union CasingNames {
    lakeFormation: String
    s3AccessGrants: String
    IAMRoleArn: String
}

// Per-variant JSON/XML name override. Wire form uses the
// rename; Crystal class name follows the member identifier.
union RenamedVariants {
    @jsonName("customJsonTag")
    defaultV: String

    @xmlName("CustomXmlTag")
    xmlNamedV: String

    @xmlFlattened
    flatListV: StringList
}

// ============================================================
// D. Pathological
// ============================================================

// Degenerate single-variant union. Should still compile and
// round-trip cleanly; tests the per-member iteration paths
// don't assume N >= 2.
union SingleVariant {
    only: String
}

// 50-variant union — compile-time stress on the case/in
// emission and the `in <Variant>` chain length.
union ManyVariants {
    v01: String v02: String v03: String v04: String v05: String
    v06: String v07: String v08: String v09: String v10: String
    v11: String v12: String v13: String v14: String v15: String
    v16: String v17: String v18: String v19: String v20: String
    v21: String v22: String v23: String v24: String v25: String
    v26: String v27: String v28: String v29: String v30: String
    v31: String v32: String v33: String v34: String v35: String
    v36: String v37: String v38: String v39: String v40: String
    v41: String v42: String v43: String v44: String v45: String
    v46: String v47: String v48: String v49: String v50: String
}
