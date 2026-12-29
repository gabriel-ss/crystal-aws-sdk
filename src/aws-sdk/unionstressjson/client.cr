require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::UnionStressJSON
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("UnionStressJson", "unionstress-json", "1.1", config, signing_name: "unionstress", sdk_id: "UnionStress JSON")
    end

    json_operation echo_aggregate_variants, "EchoAggregateVariants", ::AWS::UnionStressJSON::EchoAggregateVariantsRequest, ::AWS::UnionStressJSON::EchoAggregateVariantsResponse

    json_operation echo_casing_names, "EchoCasingNames", ::AWS::UnionStressJSON::EchoCasingNamesRequest, ::AWS::UnionStressJSON::EchoCasingNamesResponse

    json_operation echo_enum_variants, "EchoEnumVariants", ::AWS::UnionStressJSON::EchoEnumVariantsRequest, ::AWS::UnionStressJSON::EchoEnumVariantsResponse

    json_operation echo_many_variants, "EchoManyVariants", ::AWS::UnionStressJSON::EchoManyVariantsRequest, ::AWS::UnionStressJSON::EchoManyVariantsResponse

    json_operation echo_mutual_a, "EchoMutualA", ::AWS::UnionStressJSON::EchoMutualARequest, ::AWS::UnionStressJSON::EchoMutualAResponse

    json_operation echo_nested_variants, "EchoNestedVariants", ::AWS::UnionStressJSON::EchoNestedVariantsRequest, ::AWS::UnionStressJSON::EchoNestedVariantsResponse

    json_operation echo_recursive_union, "EchoRecursiveUnion", ::AWS::UnionStressJSON::EchoRecursiveUnionRequest, ::AWS::UnionStressJSON::EchoRecursiveUnionResponse

    json_operation echo_renamed_variants, "EchoRenamedVariants", ::AWS::UnionStressJSON::EchoRenamedVariantsRequest, ::AWS::UnionStressJSON::EchoRenamedVariantsResponse

    json_operation echo_scalar_variants, "EchoScalarVariants", ::AWS::UnionStressJSON::EchoScalarVariantsRequest, ::AWS::UnionStressJSON::EchoScalarVariantsResponse

    json_operation echo_shadowed_names, "EchoShadowedNames", ::AWS::UnionStressJSON::EchoShadowedNamesRequest, ::AWS::UnionStressJSON::EchoShadowedNamesResponse

    json_operation echo_single_variant, "EchoSingleVariant", ::AWS::UnionStressJSON::EchoSingleVariantRequest, ::AWS::UnionStressJSON::EchoSingleVariantResponse

    json_operation echo_tree_union, "EchoTreeUnion", ::AWS::UnionStressJSON::EchoTreeUnionRequest, ::AWS::UnionStressJSON::EchoTreeUnionResponse

    OPERATIONS = {
      {name: :echo_aggregate_variants, input: EchoAggregateVariantsRequest, output: EchoAggregateVariantsResponse, kind: :request},
      {name: :echo_casing_names, input: EchoCasingNamesRequest, output: EchoCasingNamesResponse, kind: :request},
      {name: :echo_enum_variants, input: EchoEnumVariantsRequest, output: EchoEnumVariantsResponse, kind: :request},
      {name: :echo_many_variants, input: EchoManyVariantsRequest, output: EchoManyVariantsResponse, kind: :request},
      {name: :echo_mutual_a, input: EchoMutualARequest, output: EchoMutualAResponse, kind: :request},
      {name: :echo_nested_variants, input: EchoNestedVariantsRequest, output: EchoNestedVariantsResponse, kind: :request},
      {name: :echo_recursive_union, input: EchoRecursiveUnionRequest, output: EchoRecursiveUnionResponse, kind: :request},
      {name: :echo_renamed_variants, input: EchoRenamedVariantsRequest, output: EchoRenamedVariantsResponse, kind: :request},
      {name: :echo_scalar_variants, input: EchoScalarVariantsRequest, output: EchoScalarVariantsResponse, kind: :request},
      {name: :echo_shadowed_names, input: EchoShadowedNamesRequest, output: EchoShadowedNamesResponse, kind: :request},
      {name: :echo_single_variant, input: EchoSingleVariantRequest, output: EchoSingleVariantResponse, kind: :request},
      {name: :echo_tree_union, input: EchoTreeUnionRequest, output: EchoTreeUnionResponse, kind: :request},
    }
  end
end
