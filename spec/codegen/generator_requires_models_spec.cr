require "../spec_helper"
require "file_utils"

# Without the AWS models (an uninitialized api-models-aws submodule) the
# generator would find no services, delete every generated one and
# regenerate only the vendored protocol-test bundles. It refuses instead,
# before touching anything. Runs the real generator in a scratch
# directory holding one stand-in generated service.
describe "The generator without the AWS models" do
  root = Path[__DIR__, "..", ".."].expand
  generator = File.tempname("generate")

  before_all do
    status = Process.run("crystal", ["build", (root / "src/codegen/generate.cr").to_s, "-o", generator], output: :inherit, error: :inherit)
    raise "building the generator failed" unless status.success?
  end

  after_all { File.delete?(generator) }

  {"missing" => false, "empty" => true}.each do |state, create_models_dir|
    it "exits non-zero and deletes nothing when api-models-aws/models is #{state}" do
      dir = File.tempname("codegen-no-models")
      service = Path[dir, "src", "aws-sdk", "someservice", "client.cr"]
      Dir.mkdir_p(service.parent)
      File.write(service, "# generated\n")
      Dir.mkdir_p(Path[dir, "api-models-aws", "models"]) if create_models_dir
      begin
        error = IO::Memory.new
        status = Process.run(generator, chdir: dir, output: Process::Redirect::Close, error: error)
        status.success?.should be_false
        error.to_s.should contain("git submodule update --init api-models-aws")
        File.exists?(service).should be_true
      ensure
        FileUtils.rm_rf(dir)
      end
    end
  end
end
