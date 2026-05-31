require "../../spec_helper"
require "../../support/mt_stress"
require "../../../src/aws-sdk/core/middleware/retry_token_bucket"

# AWS Standard retry quota (as in Ruby, Go and botocore): tokens refill only on
# success. A success after retries refunds the cost of the last retry; a
# first-attempt success refunds 1. Refunds are capped at capacity.

describe AWS::RetryTokenBucket do
  describe "withdraw" do
    it "starts at full capacity" do
      bucket = AWS::RetryTokenBucket.new
      bucket.available_tokens.should eq(AWS::RetryTokenBucket::CAPACITY)
    end

    it "succeeds when tokens are available and decrements" do
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw(30.0).should be_true
      bucket.available_tokens.should eq(70.0)
    end

    it "denies the withdraw when tokens are insufficient and leaves the count unchanged" do
      bucket = AWS::RetryTokenBucket.new(capacity: 10.0)
      bucket.try_withdraw(15.0).should be_false
      bucket.available_tokens.should eq(10.0)
    end
  end

  describe "kind-keyed cost" do
    it "applies the family-standard cost per Kind" do
      # transient=5, throttling=5, timeout=10. Throttling is a separate kind so the
      # adaptive rate limiter can react to it alone.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw_for(:throttling).should be_true
      bucket.available_tokens.should eq(95.0)
      bucket.try_withdraw_for(:transient).should be_true
      bucket.available_tokens.should eq(90.0)
      bucket.try_withdraw_for(:timeout).should be_true
      bucket.available_tokens.should eq(80.0)
    end
  end

  describe "refund (AWS new-retries mode)" do
    it "refunds the retry cost when a transient retry succeeded after retrying" do
      # Refund equals the withdrawn cost, so a recovered transient retry is net-zero.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw_for(:transient).should be_true
      bucket.available_tokens.should eq(95.0)
      bucket.record_success(retried: true, last_cost_kind: AWS::RetryTokenBucket::Kind::Transient)
      bucket.available_tokens.should eq(100.0)
    end

    it "refunds the timeout cost when a timeout retry succeeded" do
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw_for(:timeout).should be_true
      bucket.available_tokens.should eq(90.0)
      bucket.record_success(retried: true, last_cost_kind: AWS::RetryTokenBucket::Kind::Timeout)
      bucket.available_tokens.should eq(100.0)
    end

    it "refunds the throttling cost when a throttling retry succeeded (symmetric refund)" do
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw_for(:throttling).should be_true
      bucket.available_tokens.should eq(95.0)
      bucket.record_success(retried: true, last_cost_kind: AWS::RetryTokenBucket::Kind::Throttling)
      bucket.available_tokens.should eq(100.0)
    end

    it "refunds 1 token when a request succeeds on the first attempt" do
      # Every clean success adds 1, so a drained bucket recovers without retries.
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw(20.0)
      bucket.available_tokens.should eq(80.0)
      bucket.record_success(retried: false)
      bucket.available_tokens.should eq(81.0)
    end

    it "refunds against a partially-drained bucket up to (but not past) capacity" do
      bucket = AWS::RetryTokenBucket.new(capacity: 100.0)
      bucket.try_withdraw(96.0)                                                                  # 4 left
      bucket.record_success(retried: true, last_cost_kind: AWS::RetryTokenBucket::Kind::Timeout) # 4 + 10 = 14 (well under cap)
      bucket.available_tokens.should eq(14.0)
      bucket.record_success(retried: false) # +1
      bucket.available_tokens.should eq(15.0)
      200.times { bucket.record_success(retried: false) }
      bucket.available_tokens.should eq(100.0)
    end

    it "models a sustained brownout: drain to zero, then recover via successful retries" do
      # 500 / 5 = 100 retries drain it; 100 successful retries refill it.
      bucket = AWS::RetryTokenBucket.new
      drains = 0
      while bucket.try_withdraw_for(:transient)
        drains += 1
      end
      bucket.try_withdraw_for(:transient).should be_false # exhausted
      drains.times { bucket.record_success(retried: true, last_cost_kind: AWS::RetryTokenBucket::Kind::Transient) }
      bucket.available_tokens.should eq(AWS::RetryTokenBucket::CAPACITY)
    end
  end

  describe "AWS Standard retry constants" do
    it "matches the family reference values (Ruby / Go / botocore)" do
      AWS::RetryTokenBucket::CAPACITY.should eq(500.0)
      AWS::RetryTokenBucket::RETRY_COST.should eq(5.0)
      AWS::RetryTokenBucket::THROTTLING_COST.should eq(5.0)
      AWS::RetryTokenBucket::TIMEOUT_RETRY_COST.should eq(10.0)
      AWS::RetryTokenBucket::NO_RETRY_REFUND.should eq(1.0)
    end
  end

  # Mutex-guarded; a race shows as drift from the deterministic sum.
  describe "concurrent access" do
    it "capacity math stays consistent under concurrent withdraw+refund" do
      bucket = AWS::RetryTokenBucket.new(capacity: 500.0)
      # Half full, so the cap can't hide a lost withdrawal. Every withdraw is
      # paired with an equal refund.
      bucket.try_withdraw(250.0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 100) do
        if bucket.try_withdraw(5.0)
          bucket.refund(5.0)
        end
      end
      bucket.available_tokens.should eq(250.0)
    end

    it "never lets capacity go negative under contention" do
      # 500 / 5 allows exactly 100 withdraws; the rest must be rejected.
      bucket = AWS::RetryTokenBucket.new(capacity: 500.0)
      granted = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 25) do
        granted.add(1) if bucket.try_withdraw(5.0)
      end
      granted.get.should eq(100)
      bucket.available_tokens.should eq(0.0)
    end
  end
end
