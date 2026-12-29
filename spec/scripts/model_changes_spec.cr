require "../spec_helper"
require "file_utils"

# scripts/model_changes.cr, the release notes a model refresh writes,
# on synthetic models: it may only say a refresh has no
# backward-incompatible changes when `smithy diff` checked every
# modified service. The reports are shaped as Smithy 1.75 writes them
# (`smithy diff --format csv`): a header even when there are no
# findings, and a model it can't load as an ERROR row with id `Model`.
private HEADER = "severity,id,shape,file,line,column,message,hint,suppressionReason\n"
private MODEL  = "models/foo/service/1/foo-1.json"

private def model(*operations : String) : String
  {shapes: operations.to_h { |name| {"com.example##{name}", {type: "operation"}} }}.to_json
end

# Runs the script on one modified service, `foo`, whose update removes
# operation B; `report` is its smithy diff report (nil: none written).
private def entry(script : String, report : String?) : String
  dir = File.tempname("model-changes")
  begin
    {"old", "new"}.each { |side| Dir.mkdir_p(Path[dir, side, MODEL].parent) }
    File.write(Path[dir, "old", MODEL], model("A", "B"))
    File.write(Path[dir, "new", MODEL], model("A"))
    Dir.mkdir_p(Path[dir, "diff"])
    File.write(Path[dir, "diff", "foo-1.json.csv"], report) if report
    File.write(Path[dir, "changes.tsv"], "M\t#{MODEL}\n")
    output = IO::Memory.new
    status = Process.run(script, [Path[dir, "changes.tsv"].to_s, Path[dir, "old"].to_s, Path[dir, "new"].to_s, Path[dir, "diff"].to_s], output: output, error: :inherit)
    status.success?.should be_true
    output.to_s
  ensure
    FileUtils.rm_rf(dir)
  end
end

describe "scripts/model_changes.cr" do
  script = File.tempname("model-changes")

  before_all do
    status = Process.run("crystal", ["build", Path[__DIR__, "..", "..", "scripts", "model_changes.cr"].expand.to_s, "-o", script], output: :inherit, error: :inherit)
    raise "building scripts/model_changes.cr failed" unless status.success?
  end

  after_all { File.delete?(script) }

  it "reports no backward-incompatible changes when smithy diff checked the service and found none" do
    output = entry(script, HEADER)
    output.should contain("- `foo` (−1 operations)")
    output.should contain("`smithy diff` reports no backward-incompatible changes.")
    output.should_not contain("couldn't check")
  end

  it "lists what smithy diff found" do
    output = entry(script, HEADER + %("ERROR","RemovedOperationBinding.FromService.B","com.example#Foo","x.json",1,1,"Operation binding of `com.example#B` was removed","",""\n))
    output.should contain("- `foo`\n  - RemovedOperationBinding.FromService.B: Operation binding of `com.example#B` was removed")
    output.should_not contain("reports no backward-incompatible changes")
  end

  it "quotes trait names, which GitHub would read as mentions of users" do
    output = entry(script, HEADER + %("ERROR","ChangedDefault","com.example#Foo","x.json",1,1,"The @default trait: `@default` changed","",""\n))
    output.should contain("ChangedDefault: The `@default` trait: `@default` changed")
  end

  {
    "no report"                   => nil,
    "an empty report"             => "",
    "a report without its header" => "Exception in thread \"main\" java.lang.OutOfMemoryError\n",
    "a model it couldn't load"    => HEADER + %("ERROR","Model","","x.json",1,31,"Error parsing JSON: Unexpected end of input","",""\n),
  }.each do |shape, report|
    it "lists the service as unchecked, and claims nothing about it, when smithy diff left #{shape}" do
      output = entry(script, report)
      output.should contain("couldn't check 1 service(s); review them by hand")
      output.should contain("`foo`")
      output.should_not contain("reports no backward-incompatible changes.")
      output.should contain("no backward-incompatible changes in the services it checked")
    end
  end
end
