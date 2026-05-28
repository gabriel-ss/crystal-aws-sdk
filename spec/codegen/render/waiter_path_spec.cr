require "spec"
# Requires only the JMESPath runtime, not the Smithy-model layer, so this
# can load alongside service specs (the two conflict on JSON::Serializable).
require "../../../src/codegen/render/waiter_path.cr"

private alias WP = AWS::Codegen::Render::WaiterPath

private DEFAULT_TARGET = "test#Out"

private def compile(path : String, comparator : String, expected : String, output_target : String = DEFAULT_TARGET)
  WP.compile(path, comparator, expected, output_target)
end

describe AWS::Codegen::Render::WaiterPath do
  describe "global guards" do
    it "returns nil when the operation's output is smithy.api#Unit (no shape to walk)" do
      compile("Anything", "stringEquals", "x", "smithy.api#Unit").should be_nil
    end

    it "returns nil for an unknown comparator (acceptor lands on Unsupported)" do
      compile("State", "objectEquals", "{}").should be_nil
      compile("State", "lengthEquals", "5").should be_nil
      compile("State", "anyNumberEquals", "1").should be_nil
    end

    it "returns nil for paths that fail the JMESPath parser" do
      compile("1Bad", "stringEquals", "x").should be_nil
    end
  end

  describe "exact predicates" do
    {
      {"StackStatus", "stringEquals", "COMPLETE"}                => %((__output.try(&.stack_status).try { |__v| __v.to_s == "COMPLETE" })),
      {"Name", "stringEquals", %(has"quote)}                     => %((__output.try(&.name).try { |__v| __v.to_s == "has\\"quote" })),
      {"Reservation.Instances.State", "stringEquals", "running"} => %((__output.try(&.reservation).try(&.instances).try(&.state).try { |__v| __v.to_s == "running" })),
      {"Active", "booleanEquals", "true"}                        => "(__output.try(&.active) == true)",
      {"Active", "booleanEquals", "false"}                       => "(__output.try(&.active) == false)",
      {"Active", "booleanEquals", "yes"}                         => "(__output.try(&.active) == false)",
      {"Items[]", "anyStringEquals", "x"}                        => %(((__arr = __output.try(&.items)); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "x" })),
      {"Items[].Name", "anyStringEquals", "n"}                   => %(((__arr = __output.try(&.items).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "n" })),
      {"Items[*].Name", "anyStringEquals", "n"}                  => %(((__arr = __output.try(&.items).try(&.map { |__el| __el.try(&.name) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "n" })),
      {"States[]", "allStringEquals", "active"}                  => %(((__arr = __output.try(&.states)); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "active" })),
    }.each do |(path, comparator, expected), predicate|
      it "compiles #{path} #{comparator} #{expected}" do
        compile(path, comparator, expected).should eq(predicate)
      end
    end
  end

  describe "typed projection emission" do
    it "compiles a multi-level projection — Reservations[].Instances[].State.Name" do
      result = compile("Reservations[].Instances[].State.Name", "anyStringEquals", "running").not_nil!
      result.should contain(".reservations")
      result.should contain(".instances")
      result.should contain(".state")
      result.should contain(".name")
      # Each projection level emits a map; any?/all? walk the nested arrays.
      result.scan(/\.map \{ \|__el\|/).size.should be >= 2
    end
  end

  describe "comparator and path mismatches" do
    it "stringEquals against a projection — falls back to nil" do
      compile("Items[]", "stringEquals", "x").should be_nil
    end

    it "anyStringEquals against a scalar — falls back to nil" do
      compile("State", "anyStringEquals", "x").should be_nil
    end
  end

  describe "length(path) [op] N predicates" do
    # The common waiter shape `length(X) > \`0\`` with `booleanEquals: true`
    # compiles to a typed size comparison.

    it "supports >=, <, <=, ==, !=" do
      %w[>= < <= == !=].each do |op|
        compile("length(Items) #{op} `5`", "booleanEquals", "true").not_nil!.should contain("__cmp_l #{op} __cmp_r")
      end
    end

    it "compiles `length(X[].Y) > N` against a projected path" do
      result = compile("length(InternetGateways[].InternetGatewayId) > `0`", "booleanEquals", "true").not_nil!
      result.should contain(".internet_gateways")
      result.should contain(".internet_gateway_id")
      result.should contain(".size")
      result.should contain("__cmp_l > __cmp_r")
    end

    it "treats `booleanEquals: false` via `== false` polarity (nil→no match either way)" do
      result = compile("length(Items) > `0`", "booleanEquals", "false").not_nil!
      result.should end_with(") == false)")
    end

    it "compiles nested length() expressions without local-variable collision (ECS ServicesStable shape)" do
      # ECS `wait_until_services_stable` nests one `length()` inside another's
      # filter. Each length scopes its value inside its own `.try` block; a
      # shared `(__v = expr)` temporary could not nest.
      result = compile(
        "length(services[?!(length(deployments[?status == 'PRIMARY']) == `1`)]) == `0`",
        "booleanEquals",
        "true",
      ).not_nil!
      result.should_not contain("__v = ")
      result.scan(".try(&.size)").size.should be >= 2
    end
  end

  describe "length() outside booleanEquals" do
    it "rejects length() wrapped in non-boolean comparators" do
      # Fall through to Unsupported rather than emit a dubious comparison.
      compile("length(Items) > `0`", "stringEquals", "true").should be_nil
    end
  end

  describe "inline boolean expressions (booleanEquals comparator)" do
    # Some waiters (NeptuneGraph, Export/Import tasks) use a JMESPath
    # expression that yields a bool directly; it is emitted as-is and
    # compared with `== expected_bool`.

    it "compiles a single inequality — `status != 'DELETING'`" do
      compile("status != 'DELETING'", "booleanEquals", "true").should eq(
        %(((__output.try(&.status).try(&.to_s) != "DELETING") == true))
      )
    end

    it "compiles a single equality — `status == 'ACTIVE'`" do
      compile("status == 'ACTIVE'", "booleanEquals", "true").should eq(
        %(((__output.try(&.status).try(&.to_s) == "ACTIVE") == true))
      )
    end

    it "inverts polarity via `== false` (nil-safe both ways)" do
      compile("status != 'DELETING'", "booleanEquals", "false").should eq(
        %(((__output.try(&.status).try(&.to_s) != "DELETING") == false))
      )
    end

    it "compiles an AND of two inequalities — `status != 'CANCELLING' && status != 'CANCELLED'`" do
      # Crystal's `&&` already propagates nil (`nil && x → nil`), so no `.try` chain.
      compile("status != 'CANCELLING' && status != 'CANCELLED'", "booleanEquals", "true").should eq(
        %((((__output.try(&.status).try(&.to_s) != "CANCELLING") && (__output.try(&.status).try(&.to_s) != "CANCELLED")) == true))
      )
    end

    it "compiles an OR via `.try` chain (nil in either arm → whole nil)" do
      # Crystal's `nil || false` is `false`, which would report an errored arm
      # as a definite non-match; the `.try` chain propagates nil instead.
      compile("status == 'A' || status == 'B'", "booleanEquals", "true").should eq(
        %(((((__output.try(&.status).try(&.to_s) == "A")).try { |__or_l| ((__output.try(&.status).try(&.to_s) == "B")).try { |__or_r| __or_l || __or_r } }) == true))
      )
    end

    it "compiles NOT via `.try` wrap (nil-inner stays nil, not `!nil = true`)" do
      compile("!(status == 'A')", "booleanEquals", "true").should eq(
        %(((((__output.try(&.status).try(&.to_s) == "A")).try { |__not_b| !__not_b }) == true))
      )
    end

    it "compiles paren-wrapped expressions transparently" do
      compile("(status != 'X')", "booleanEquals", "true").should eq(
        %(((__output.try(&.status).try(&.to_s) != "X") == true))
      )
    end

    it "does NOT coerce a nil accessor to '' on `==` — spurious empty-string match stays impossible" do
      # `nil == ""` is false, matching JMESPath's `null == ''`.
      compile("status == ''", "booleanEquals", "true").should eq(
        %(((__output.try(&.status).try(&.to_s) == "") == true))
      )
    end

    it "refuses boolean expressions wrapped in stringEquals (semantic mismatch)" do
      # A stringEquals comparator on a bool-producing path would misclassify.
      compile("status != 'X'", "stringEquals", "true").should be_nil
    end

    it "refuses numeric inequalities against a string literal (would always be false)" do
      compile("status > 'X'", "booleanEquals", "true").should be_nil
    end
  end

  describe "object projection (`.*` over a Map's values)" do
    # SES `IdentityExists` polls `VerificationAttributes.*.VerificationStatus`
    # over a Map<String, Attrs>.
    it "translates `.*` to `.values` and projects further" do
      compile("VerificationAttributes.*.VerificationStatus", "allStringEquals", "Success").should eq(
        %(((__arr = __output.try(&.verification_attributes).try(&.values).try(&.map { |__el| __el.try(&.verification_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Success" }))
      )
    end

    it "supports a bare `.*` terminator (no further dotted access)" do
      compile("Attributes.*", "anyStringEquals", "X").should eq(
        %(((__arr = __output.try(&.attributes).try(&.values)); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "X" }))
      )
    end
  end

  describe "numeric comparators (length(), path-to-path, path-to-literal)" do
    it "compiles `length(Items) > 0` to a `.size > 0` predicate (nil propagates through the wrap)" do
      # An absent list gives nil, which the wrap collapses to no-match.
      compile("length(Items) > `0`", "booleanEquals", "true").should eq(
        %(((((__output.try(&.items)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))
      )
    end

    it "compiles `length(X) == length(Y)` (path-to-path)" do
      compile("length(A) == length(B)", "booleanEquals", "true").should eq(
        %(((((__output.try(&.a)).try(&.size)).try { |__cmp_l| ((__output.try(&.b)).try(&.size)).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))
      )
    end

    it "compiles `path == path` treating absent numerics as null (ECS runningCount == desiredCount)" do
      # Absent numerics must not coerce to 0: with both counts missing,
      # `runningCount == desiredCount` would report an unpublished
      # deployment as stable.
      compile("running_count == desired_count", "booleanEquals", "true").should eq(
        %((((__output.try(&.running_count)).try { |__cmp_l| (__output.try(&.desired_count)).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))
      )
    end
  end

  describe "filter projections (`[?cond]`)" do
    # DynamoDB `KinesisStreamingDestinationActive` and ECS `ServicesStable`
    # filter a list and feed the result into `length()`.

    it "compiles a filter with a string-equality condition" do
      compile("Items[?Status == 'ACTIVE']", "anyStringEquals", "ACTIVE").should match(
        /select \{ \|__el\| \(__el\.try\(&\.status\)\.try\(&\.to_s\) == "ACTIVE"\) \}/
      )
    end

    it "compiles `length(X[?cond])` with an OR condition (DynamoDB Kinesis shape)" do
      compiled = compile(
        "length(KinesisDataStreamDestinations[?DestinationStatus == 'DISABLED' || DestinationStatus == 'ENABLE_FAILED']) > `0`",
        "booleanEquals", "true"
      )
      compiled.should_not be_nil
      compiled.not_nil!.should contain("select")
      compiled.not_nil!.should contain(%(__el.try(&.destination_status).try(&.to_s) == "DISABLED"))
      compiled.not_nil!.should contain(%(__el.try(&.destination_status).try(&.to_s) == "ENABLE_FAILED"))
      compiled.not_nil!.should contain("__cmp_l > __cmp_r")
    end

    it "compiles the full DynamoDB KinesisStreamingDestinationActive expression end-to-end" do
      # `length(X) > 0 && length(X[?A == 'a' || A == 'b']) == length(X)`
      compiled = compile(
        "length(KinesisDataStreamDestinations) > `0` && length(KinesisDataStreamDestinations[?DestinationStatus == 'DISABLED' || DestinationStatus == 'ENABLE_FAILED']) == length(KinesisDataStreamDestinations)",
        "booleanEquals", "true"
      )
      compiled.should_not be_nil
      compiled.not_nil!.should contain("__output.try(&.kinesis_data_stream_destinations)")
      compiled.not_nil!.should contain("__cmp_l > __cmp_r")
      compiled.not_nil!.should contain("__cmp_l == __cmp_r")
    end

    it "compiles the full ECS ServicesStable expression end-to-end" do
      # `length(services[?!(length(deployments) == 1 && runningCount == desiredCount)]) == 0`
      compiled = compile(
        "length(services[?!(length(deployments) == `1` && runningCount == desiredCount)]) == `0`",
        "booleanEquals", "true"
      )
      compiled.should_not be_nil
      compiled.not_nil!.should contain("select")
      # NOT is a `.try` wrap so an errored inner stays nil instead of `!nil = true`.
      compiled.not_nil!.should contain("!__not_b")
      compiled.not_nil!.should contain("__el.try(&.deployments)")
      compiled.not_nil!.should contain("__el.try(&.running_count)")
      compiled.not_nil!.should contain("__el.try(&.desired_count)")
    end
  end

  describe "still-unsupported AST shapes (return nil for Unsupported acceptor)" do
    it "rejects function calls other than length()" do
      compile("max(Items)", "stringEquals", "x").should be_nil
    end

    it "rejects slices" do
      compile("Items[0:5]", "stringEquals", "x").should be_nil
    end

    it "rejects multi-select" do
      compile("Items[*].{Name: Name}", "stringEquals", "x").should be_nil
    end

    it "rejects positional index access" do
      compile("Items[0]", "stringEquals", "x").should be_nil
    end

    it "rejects pipe expressions" do
      compile("Items | [0]", "stringEquals", "x").should be_nil
    end
  end

  describe "receiver parameter (emitted identifier)" do
    # The waiter writer passes `receiver: "__o"` so the predicate reads the
    # not-nil-bound output directly.

    it "defaults to __output" do
      compiled = compile("State", "stringEquals", "AVAILABLE")
      compiled.not_nil!.should contain("__output")
      compiled.not_nil!.should_not contain("__o.")
    end

    it "honors an explicit receiver: __o" do
      compiled = WP.compile("State", "stringEquals", "AVAILABLE", DEFAULT_TARGET, receiver: "__o")
      compiled.not_nil!.should contain("__o.try")
      compiled.not_nil!.should_not contain("__output")
    end

    it "receiver parameter threads through the boolean-expression path (length(X) > 0)" do
      compiled = WP.compile("length(Items) > `0`", "booleanEquals", "true", DEFAULT_TARGET, receiver: "__o")
      compiled.not_nil!.should contain("__o.")
      compiled.not_nil!.should_not contain("__output")
    end
  end

  describe "contains() with a single-bool MultiSelectList (AutoScaling GroupInService shape)" do
    it "compiles `contains(X[].[bool][], `false`)` to an any?-with-negated-bool" do
      compiled = compile(
        "contains(AutoScalingGroups[].[length(Instances[?LifecycleState=='InService']) >= MinSize][], `false`)",
        "booleanEquals", "false"
      )
      compiled.should_not be_nil
      compiled.not_nil!.should contain("__output.try(&.auto_scaling_groups)")
      compiled.not_nil!.should contain(".any? { |__el|")
      compiled.not_nil!.should contain(%(__el.try(&.instances).try(&.select { |__el| (__el.try(&.lifecycle_state).try(&.to_s) == "InService") })))
      compiled.not_nil!.should contain("__el.try(&.min_size)")
      # Negation is `== false`, not `!(...)`: `!nil` is true and would
      # misclassify a nil element.
      compiled.not_nil!.should contain("== false")
      compiled.not_nil!.should_not match(/\!\([^)]*(__cmp_l|>=)[^)]*\)/)
    end

    it "compiles `contains(X[].[bool][], `true`)` to an any?-with-bool" do
      compiled = compile(
        "contains(AutoScalingGroups[].[length(Instances[?LifecycleState=='InService']) >= MinSize][], `true`)",
        "booleanEquals", "true"
      )
      compiled.should_not be_nil
      compiled.not_nil!.should contain(".any? { |__el|")
      compiled.not_nil!.should_not match(/\.any? \{ \|__el\| !\(/)
    end
  end
end
