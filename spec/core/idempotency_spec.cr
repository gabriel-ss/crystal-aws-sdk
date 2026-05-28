require "../spec_helper"
require "../support/mt_stress"
require "../../src/aws-sdk/core/idempotency"

describe AWS::Core do
  # The idempotency-token generator override is per fiber, so a spec's
  # deterministic generator never leaks to fibers running other specs.
  describe ".with_token_generator" do
    it "with_token_generator scopes the override to the current fiber only" do
      correct = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 100) do |i|
        expected = "fiber-#{i}-token"
        AWS::Core.with_token_generator(-> { expected }) do
          # Let peer fibers install their overrides between our set and read.
          ::Fiber.yield
          observed = AWS::Core.idempotency_token_generator.call
          correct.add(1) if observed == expected
        end
      end
      correct.get.should eq(8 * 100)
    end

    it "nested with_token_generator restores the outer generator on inner exit" do
      AWS::Core.with_token_generator(-> { "outer" }) do
        AWS::Core.idempotency_token_generator.call.should eq("outer")
        AWS::Core.with_token_generator(-> { "inner" }) do
          AWS::Core.idempotency_token_generator.call.should eq("inner")
        end
        AWS::Core.idempotency_token_generator.call.should eq("outer")
      end
      # Default generator: a UUID or the protocol-test sentinel, never "outer".
      AWS::Core.idempotency_token_generator.call.should_not eq("outer")
    end
  end
end
