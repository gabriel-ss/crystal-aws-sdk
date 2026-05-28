require "spec"
require "../../../src/codegen/render/op_ctx_path"

# `OpCtxPath.compile` lowers `smithy.rules#operationContextParams`
# JMESPath to typed accessor chains. Anything outside the supported
# surface returns nil so the client writer fails at codegen time.

private alias P = AWS::Codegen::Render::OpCtxPath

describe AWS::Codegen::Render::OpCtxPath do
  it "lowers dotted paths to try-chains" do
    P.compile("TableCreationParameters.TableName", "string")
      .should eq("input.try(&.table_creation_parameters).try(&.table_name)")
  end

  it "lowers keys() over a map member" do
    P.compile("keys(RequestItems)", "stringArray")
      .should eq("input.try(&.request_items).try(&.keys)")
  end

  it "lowers star projections with a compact for the null-dropping semantics" do
    P.compile("TransactItems[*].Get.TableName", "stringArray")
      .should eq("input.try(&.transact_items).try(&.map { |__el| __el.try(&.get) })" \
                 ".try(&.map { |__el| __el.try(&.table_name) }).try(&.compact)")
  end

  it "lowers projection-into-multiselect-flatten" do
    expr = P.compile(
      "TransactItems[*].[ConditionCheck.TableName, Put.TableName, Delete.TableName, Update.TableName][]",
      "stringArray")
    expr.should eq(
      "input.try(&.transact_items).try(&.flat_map { |__el| " \
      "[__el.try(&.condition_check).try(&.table_name), __el.try(&.put).try(&.table_name), " \
      "__el.try(&.delete).try(&.table_name), __el.try(&.update).try(&.table_name)] }.compact)")
  end

  it "honors the receiver parameter" do
    P.compile("Flag", "boolean", receiver: "__input")
      .should eq("__input.try(&.flag)")
  end

  it "routes reserved member names through accessor naming" do
    # `hash` must reach the `hash_v` accessor, not `Object#hash`.
    P.compile("Nested.Hash", "string")
      .should eq("input.try(&.nested).try(&.hash_v)")
  end

  it "returns nil on scalar/array type mismatches so codegen fails loudly" do
    # Either mismatch would emit a `.copy_with` that doesn't type-check.
    P.compile("TableCreationParameters.TableName", "stringArray").should be_nil
    P.compile("TransactItems[*].Get.TableName", "string").should be_nil
    P.compile("keys(RequestItems)", "string").should be_nil
  end

  it "returns nil for expressions outside the lowering surface" do
    P.compile("length(Items)", "string").should be_nil     # non-keys function
    P.compile("Items[0].Name", "string").should be_nil     # index access
    P.compile("not a jmespath ((", "string").should be_nil # syntax error
  end
end
