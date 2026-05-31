require "../spec_helper"
require "../../src/codegen/writers/endpoint_resolver_writer"
require "../../src/codegen/render/op_ctx_path"
require "../../src/codegen/writers/client_writer_shared"
require "../../src/aws-sdk/core/endpoints/rule_set"

# Duck-typed operation exposing what `endpoint_params_expression_for` reads,
# carrying a bool op-ctx binding that no shipped model has.
private class BoolOpCtxOperationMock
  def operation_context_params : Hash(String, String)
    {"Flag" => "Options.DryRun"}
  end

  def has_context_params? : Bool
    false
  end

  def unit_input? : Bool
    false
  end

  def op_ctx_param_type(name : String) : String
    "boolean"
  end
end

# Writer-level tests for emit paths that only hypothetical rule sets reach;
# the AWS corpus does not exercise them.

private alias Writer = AWS::Codegen::Render::EndpointResolverWriter

# Rule set with the caller's `"parameters"` and one trivial endpoint rule.
private def rule_set_with_parameters(parameters : String) : ::AWS::Endpoints::RuleSet
  ::AWS::Endpoints::RuleSet.from_trait(<<-JSON
    {
      "version": "1.0",
      "parameters": #{parameters},
      "rules": [
        {
          "type": "endpoint",
          "conditions": [],
          "endpoint": { "url": "https://example.com" }
        }
      ]
    }
    JSON
  )
end

describe Writer do
  describe "AccountId / AccountIdEndpointMode co-declaration guard" do
    it "accepts the conventional binding (AccountId + AccountIdEndpointMode as strings)" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "AccountId": {"type": "string", "builtIn": "AWS::Auth::AccountId"},
          "AccountIdEndpointMode": {"type": "string", "builtIn": "AWS::Auth::AccountIdEndpointMode"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      io.to_s.should contain("endpoint_params.account_id_endpoint_mode")
    end

    it "threads the mode struct field name from the actual parameter binding (non-conventional name)" do
      # Smithy allows any parameter name, so the writer takes the field name
      # from the parameter bound to the builtIn.
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "AccountId": {"type": "string", "builtIn": "AWS::Auth::AccountId"},
          "Mode": {"type": "string", "builtIn": "AWS::Auth::AccountIdEndpointMode"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      output = io.to_s
      output.should contain("endpoint_params.mode")
      output.should_not contain("endpoint_params.account_id_endpoint_mode")
    end

    it "raises Unlowerable when AccountId is bound without a peer AccountIdEndpointMode" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "AccountId": {"type": "string", "builtIn": "AWS::Auth::AccountId"}
        }
        PARAMS
      )
      ex = expect_raises(Writer::Unlowerable, /peer `AWS::Auth::AccountIdEndpointMode`/) do
        Writer.new("Fixture", rs)
      end
      ex.message.not_nil!.should contain("Fixture")
    end

    it "accepts rule sets that bind neither AccountId nor the mode (the common case)" do
      # Most services land here; the guard must be a no-op.
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Region": {"type": "string", "builtIn": "AWS::Region"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      io.to_s.should_not contain("__effective_mode")
    end
  end

  # Each builtIn's `config.*` read has a fixed Crystal type; a rule set
  # declaring a different `type` must fail at codegen time rather than
  # produce a union-typed parameter.
  describe "builtIn / declared-type consistency" do
    it "raises Unlowerable when AWS::Auth::AccountId is declared non-string" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "AccountId": {"type": "boolean", "builtIn": "AWS::Auth::AccountId"},
          "AccountIdEndpointMode": {"type": "string", "builtIn": "AWS::Auth::AccountIdEndpointMode"}
        }
        PARAMS
      )
      expect_raises(Writer::Unlowerable, /`AWS::Auth::AccountId` with declared type `boolean` — expected `string`/) do
        Writer.new("Fixture", rs)
      end
    end

    it "raises Unlowerable when AWS::Auth::AccountIdEndpointMode is declared non-string" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "AccountId": {"type": "string", "builtIn": "AWS::Auth::AccountId"},
          "AccountIdEndpointMode": {"type": "boolean", "builtIn": "AWS::Auth::AccountIdEndpointMode"}
        }
        PARAMS
      )
      expect_raises(Writer::Unlowerable, /`AWS::Auth::AccountIdEndpointMode` with declared type `boolean` — expected `string`/) do
        Writer.new("Fixture", rs)
      end
    end

    it "raises Unlowerable when a boolean-declared builtIn shows up as string" do
      # A string-declared UseFIPS would compile as `Bool | String`.
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "UseFIPS": {"type": "string", "builtIn": "AWS::UseFIPS"}
        }
        PARAMS
      )
      expect_raises(Writer::Unlowerable, /`AWS::UseFIPS` with declared type `string` — expected `boolean`/) do
        Writer.new("Fixture", rs)
      end
    end

    it "raises Unlowerable when Region is declared non-string" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Region": {"type": "boolean", "builtIn": "AWS::Region"}
        }
        PARAMS
      )
      expect_raises(Writer::Unlowerable, /`AWS::Region` with declared type `boolean` — expected `string`/) do
        Writer.new("Fixture", rs)
      end
    end

    it "raises Unlowerable when a stringArray param binds an unknown builtIn" do
      # Unknown builtIns must raise for stringArray as they do for string/bool.
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Tags": {"type": "stringArray", "builtIn": "AWS::Unknown::Tags"}
        }
        PARAMS
      )
      expect_raises(Writer::Unlowerable, /builtIn `AWS::Unknown::Tags`/) do
        io = ::IO::Memory.new
        Writer.new("Fixture", rs).to_s(io)
      end
    end

    it "ignores non-builtIn parameters (contextParam / plain declaration)" do
      # Non-builtIn params read no `config.*`, so `verify_builtin_types` skips them.
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Bucket": {"type": "string"},
          "ForcePathStyle": {"type": "boolean"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      io.to_s.should contain("Fixture")
    end
  end

  # Smithy rules-engine parameter precedence: staticContextParams outrank
  # contextParam, so the emit reads `static_endpoint_params` first.
  describe "parameter-source precedence (static > contextParam)" do
    it "emits `static_endpoint_params` before `endpoint_params` for string params" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Bucket": {"type": "string"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      output = io.to_s
      # Anchor on `= ` so this doesn't match inside `static_endpoint_params.bucket`.
      static_idx = output.index!("= static_endpoint_params.bucket")
      context_idx = output.index!("= endpoint_params.bucket")
      static_idx.should be < context_idx
    end

    it "emits `static_endpoint_params` before `endpoint_params` for bool params" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "Force": {"type": "boolean"}
        }
        PARAMS
      )
      io = ::IO::Memory.new
      Writer.new("Fixture", rs).to_s(io)
      output = io.to_s
      static_idx = output.index!("= static_endpoint_params.force")
      context_idx = output.index!("= endpoint_params.force if")
      static_idx.should be < context_idx
    end

    it "preserves false and array defaults after higher-priority values" do
      rs = rule_set_with_parameters(<<-PARAMS
        {
          "UseFIPS": {"type": "boolean", "builtIn": "AWS::UseFIPS", "default": false},
          "Tags": {"type": "stringArray", "default": ["a", "b"]}
        }
        PARAMS
      )
      output = Writer.new("Fixture", rs).to_s
      output.should contain(<<-CR
            param_use_fips = config.use_fips? if param_use_fips.nil?
            param_use_fips = false if param_use_fips.nil?
        CR
      )
      output.should contain(<<-CR
            param_tags ||= endpoint_params.tags
            if param_tags.nil?
              param_tags = [] of String
              param_tags.not_nil! << "a"
              param_tags.not_nil! << "b"
        CR
      )
    end
  end

  # operationContextParams must not overwrite (or nil-clobber) a
  # caller-supplied `@contextParam`. `||` suffices for strings; `Bool?` needs a
  # `.nil?` check so an explicit `false` survives.
  describe "operationContextParams merge preserves contextParam values" do
    it "emits `__ep.field || <lowered accessor>` inside .copy_with for string params" do
      # DynamoDB `ImportTable` binds `ResourceArn` via operationContextParams.
      text = ::File.read("src/aws-sdk/dynamodb/client.cr")
      text.should contain("__ep.resource_arn || input.try(&.table_creation_parameters).try(&.table_name)")
      text.should_not match(/copy_with\(\s*resource_arn:\s*input\.try/)
    end

    # No shipped model binds a bool op-ctx, so this uses a duck-typed operation.
    it "emits `__ep.field.nil? ? <lowered> : __ep.field` for bool op-ctx params" do
      op = BoolOpCtxOperationMock.new
      expr = AWS::Codegen::Render::ClientWriterShared.endpoint_params_expression_for(
        op, module_name: "Fixture")
      expr.should contain("__ep.flag.nil? ? input.try(&.options).try(&.dry_run) : __ep.flag")
      expr.should_not contain("__ep.flag || input.try")
    end
  end

  # The resolver is one method, so the lowering avoids locals and
  # blocks that Crystal's type inference would have to process at
  # every branch.
  describe "condition and template lowering" do
    rs = ::AWS::Endpoints::RuleSet.from_trait(<<-'JSON'
      {
        "version": "1.0",
        "parameters": {
          "Region": {"type": "string", "builtIn": "AWS::Region"},
          "UseFIPS": {"type": "boolean", "builtIn": "AWS::UseFIPS"}
        },
        "rules": [
          {
            "type": "endpoint",
            "conditions": [
              {"fn": "booleanEquals", "argv": [{"ref": "UseFIPS"}, true]},
              {"fn": "aws.partition", "argv": [{"ref": "Region"}], "assign": "PartitionResult"},
              {"fn": "stringEquals", "argv": [{"fn": "getAttr", "argv": [{"ref": "PartitionResult"}, "name"]}, "aws"]}
            ],
            "endpoint": {"url": "https://s3.{Region}.{PartitionResult#dnsSuffix}/a\"b#{{c}}"}
          }
        ]
      }
      JSON
    )
    io = ::IO::Memory.new
    Writer.new("Fixture", rs).to_s(io)
    output = io.to_s

    it "lowers equality to a single helper call with no temporaries" do
      output.should contain("if (::AWS::Endpoints::Builtins.equals_typed(param_use_fips, true)) == true")
      output.should_not contain("begin")
    end

    it "binds in the `if` so the binding is narrowed for later attribute access" do
      output.should contain("if bound_partition_result = ::AWS::Endpoints::Builtins.aws_partition_typed(param_region)")
      output.should contain(%(::AWS::Endpoints::Builtins.equals_typed((bound_partition_result)[:name], "aws")))
      output.should_not contain(".try(")
      output.should_not match(/__c\d+/)
    end

    it "lowers a template to an interpolated string with escaped literal text" do
      output.should_not contain("String.build")
      output.should contain(%q(::URI.parse("https://s3.#{::AWS::Endpoints::Builtins.typed_template_string(param_region, "Region")}.#{::AWS::Endpoints::Builtins.typed_template_string(bound_partition_result[:dnsSuffix], "PartitionResult#dnsSuffix")}/a\"b\#{c}")))
    end

    it "preserves a parent binding when a child condition reuses its name and fails" do
      nested = ::AWS::Endpoints::RuleSet.from_trait(<<-JSON
        {
          "version": "1.0",
          "parameters": {"Region": {"type": "string"}},
          "rules": [{
            "type": "tree",
            "conditions": [{"fn": "aws.partition", "argv": [{"ref": "Region"}], "assign": "Result"}],
            "rules": [{
              "type": "error",
              "conditions": [{"fn": "parseURL", "argv": ["invalid"], "assign": "Result"}],
              "error": "{Result#authority}"
            }, {
              "type": "error",
              "error": "Região {{teste}} {Region} — {Result#supportsFIPS}"
            }]
          }]
        }
        JSON
      )
      emitted = Writer.new("Fixture", nested).to_s
      emitted.should contain("if _bound_result = ")
      emitted.should contain("typed_template_string(_bound_result[:authority]")
      emitted.should contain("Região {teste} ")
      emitted.should contain("typed_template_bool(bound_result[:supportsFIPS]")
    end

    it "ends with a fallback error only when every rule can fall through" do
      fallback = "no rule matched the given parameters"
      condition = %({"fn": "isSet", "argv": [{"ref": "Region"}]})
      always = %({"type": "error", "error": "e"})
      sometimes = %({"type": "error", "conditions": [#{condition}], "error": "e"})
      {
        "[#{always}]"                                                             => false,
        "[#{sometimes}]"                                                          => true,
        "[#{sometimes}, #{always}]"                                               => false,
        %([{"type": "tree", "rules": [#{sometimes}]}])                            => true,
        %([{"type": "tree", "rules": [#{sometimes}, #{always}]}])                 => false,
        %([{"type": "tree", "conditions": [#{condition}], "rules": [#{always}]}]) => true,
      }.each do |rules, expected|
        rule_set = ::AWS::Endpoints::RuleSet.from_trait(%({"version": "1.0", "parameters": {"Region": {"type": "string"}}, "rules": #{rules}}))
        Writer.new("Fixture", rule_set).to_s.includes?(fallback).should eq(expected)
      end
    end

    it "rejects an unclosed placeholder after a multibyte literal" do
      malformed = ::AWS::Endpoints::RuleSet.from_trait(<<-JSON
        {"version": "1.0", "parameters": {}, "rules": [{"type": "error", "error": "Região {Name"}]}
        JSON
      )
      expect_raises(Writer::Unlowerable, /unbalanced/) { Writer.new("Fixture", malformed).to_s }
    end
  end
end
