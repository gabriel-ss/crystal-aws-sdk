require "../spec_helper"
require "./mt_stress"

# Meta-tests for the MT stress harness; the MT stress specs can only be trusted
# when these pass.

describe AWS::Spec do
  describe ".mt_stress" do
    it "meta-test: runs fibers in parallel, not just interleaved" do
      # Neither fiber yields, so they can only meet on two threads.
      arrived = ::Atomic(Int32).new(0)
      met = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 2, workers: 2, iterations: 1) do
        arrived.add(1)
        deadline = Time.instant + 2.seconds
        while arrived.get < 2 && Time.instant < deadline
          Intrinsics.pause
        end
        met.add(1) if arrived.get == 2
      end
      met.get.should eq(2)
    end

    it "meta-test: an Atomic counter runs to the expected total (harness doesn't spuriously lose work)" do
      # Properly synchronized work must all land: no dropped or repeated runs.
      counter = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 100) do
        1000.times { counter.add(1) }
      end
      counter.get.should eq(800_000)
    end

    it "meta-test: exceptions in a stress fiber surface to the caller (not swallowed)" do
      # A raise inside a stress fiber must fail the spec, not die with the fiber.
      expect_raises(::Exception, /synthetic stress crash/) do
        AWS::Spec.mt_stress(fibers: 4, iterations: 10) do |i|
          raise "synthetic stress crash from fiber #{i}" if i == 1
        end
      end
    end

    it "meta-test: yields each fiber index exactly once per iteration" do
      # Callers partition work by fiber index; each index writes its own slot.
      runs = Array.new(8, 0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 50) { |i| runs[i] += 1 }
      runs.should eq(Array.new(8, 50))
    end
  end
end
