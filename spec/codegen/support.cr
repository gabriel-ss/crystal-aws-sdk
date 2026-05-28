require "json"
require "../../src/codegen/warnings"
require "../../src/codegen/models/shape"
require "../../src/codegen/models/service"
require "../../src/codegen/models/*"
require "../../src/codegen/render"
require "../../src/codegen/render/doc"
require "../../src/codegen/writers"

# Runs parts of the generator on a Smithy model written in a spec: the
# JSON object of its shapes, by shape ID.
module CodegenSpecSupport
  def self.renderer(model : String) : AWS::Codegen::Render::Renderer
    AWS::Codegen::Render::Renderer.new(Hash(String, AWS::Codegen::ServiceAPI::Shape).from_json(model))
  end

  # The source generated for one structure.
  def self.render_structure(model : String, shape_id : String) : String
    AWS::Codegen::Render::Structure.new(renderer(model), shape_id).to_s
  end
end
