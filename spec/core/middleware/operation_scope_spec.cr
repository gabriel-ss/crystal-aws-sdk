require "../../spec_helper"
require "../../support/mt_stress"
require "../../../src/aws-sdk/core/middleware/operation_scope"

describe AWS::Middleware::OperationScope do
  # `OperationScope` guards the cancel-handle array with a mutex: the
  # abandoned attempt's pop and the next attempt's push run concurrently.
  it "cancel_handles stay consistent under concurrent push, delete and snapshot" do
    scope = AWS::Middleware::OperationScope.new
    permanent = AWS::CancellationHandle.new
    scope.push_cancel_handle(permanent)
    # `PooledClient` hands the snapshot to `ConnectionPool#checkout`: one
    # missing a registered handle would leave a timeout unable to abort it.
    incomplete = ::Atomic(Int32).new(0)
    AWS::Spec.mt_stress(fibers: 8, iterations: 500) do |i|
      if i.even?
        h = AWS::CancellationHandle.new
        scope.push_cancel_handle(h)
        scope.delete_cancel_handle(h)
      else
        incomplete.add(1) unless scope.cancel_handles_snapshot.includes?(permanent)
      end
    end
    incomplete.get.should eq(0)
    scope.cancel_handles.should eq([permanent])
  end
end
