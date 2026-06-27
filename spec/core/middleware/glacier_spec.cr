require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/core/middleware/glacier"
require "../../../src/aws-sdk/glacier"

# Smithy Glacier customizations: X-Amz-Glacier-Version on every request,
# accountId defaults to "-", and upload ops get linear and tree SHA-256 headers.

private def fake_context(operation : String, body : (::String | ::Bytes | ::IO)? = nil) : AWS::Middleware::Context
  AWS::Middleware::Context.new(
    request: ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, body),
    endpoint: ::URI.parse("https://glacier.us-east-1.amazonaws.com"),
    service: "glacier",
    region: "us-east-1",
    operation: operation,
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ),
  )
end

# Returns at most 64 KiB per read, as a network file system may.
private class ShortReadBody < AWS::Core::RetryableFileBody
  def read(slice : Bytes) : Int32
    super(slice[0, Math.min(slice.size, 64 * 1024)])
  end
end

private TWO_LEAVES = Bytes.new(2 * AWS::GlacierMiddleware::TREE_HASH_CHUNK_SIZE) do |i|
  i < AWS::GlacierMiddleware::TREE_HASH_CHUNK_SIZE ? 0u8 : 1u8
end

private def sha256(data : Bytes) : Bytes
  ::OpenSSL::Digest.new("SHA256").update(data).final
end

private def with_two_leaf_file(&)
  tmp = ::File.tempfile("glacier-two-leaves", &.write(TWO_LEAVES))
  begin
    yield tmp.path
  ensure
    tmp.delete
  end
end

private def expect_two_leaf_hashes(body : ::IO) : Nil
  ctx = fake_context("UploadMultipartPart", body)
  AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
  leaf_size = AWS::GlacierMiddleware::TREE_HASH_CHUNK_SIZE
  tree = ::OpenSSL::Digest.new("SHA256")
  tree.update(sha256(TWO_LEAVES[0, leaf_size]))
  tree.update(sha256(TWO_LEAVES[leaf_size, leaf_size]))
  ctx.request.headers["X-Amz-Sha256-Tree-Hash"].should eq(tree.final.hexstring)
  ctx.request.headers["X-Amz-Content-Sha256"].should eq(sha256(TWO_LEAVES).hexstring)
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::GlacierMiddleware do
  it "sets X-Amz-Glacier-Version on every request" do
    ctx = fake_context("ListVaults")
    AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["X-Amz-Glacier-Version"]?.should eq("2012-06-01")
  end

  it "leaves a caller-supplied X-Amz-Glacier-Version untouched" do
    ctx = fake_context("ListVaults")
    ctx.request.headers["X-Amz-Glacier-Version"] = "2099-12-31"
    AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["X-Amz-Glacier-Version"].should eq("2099-12-31")
  end

  it "skips checksum computation for non-upload operations" do
    ctx = fake_context("ListVaults")
    AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers.has_key?("X-Amz-Sha256-Tree-Hash").should be_false
  end

  describe "upload checksum population" do
    it "computes linear SHA256 + tree hash from an IO::Memory body" do
      body = ::IO::Memory.new("archive-payload-bytes")
      ctx = fake_context("UploadArchive", body)
      AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)

      linear = ctx.request.headers["X-Amz-Content-Sha256"]?
      tree = ctx.request.headers["X-Amz-Sha256-Tree-Hash"]?
      linear.should_not be_nil
      tree.should_not be_nil
      # One leaf: the tree hash equals SHA-256 of the body.
      linear.should eq(tree)
    end

    it "computes only the header the caller left out" do
      {"X-Amz-Content-Sha256" => "X-Amz-Sha256-Tree-Hash", "X-Amz-Sha256-Tree-Hash" => "X-Amz-Content-Sha256"}.each do |supplied, computed|
        ctx = fake_context("UploadArchive", ::IO::Memory.new("payload"))
        ctx.request.headers[supplied] = "caller-supplied"
        AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
        ctx.request.headers[supplied].should eq("caller-supplied")
        ctx.request.headers[computed].should eq(sha256("payload".to_slice).hexstring)
      end
    end

    # Two full leaves: the tree hash is SHA256(SHA256(leaf1) || SHA256(leaf2)).
    it "hashes a multi-leaf IO::Memory body" do
      expect_two_leaf_hashes(::IO::Memory.new(TWO_LEAVES))
    end

    it "hashes a multi-leaf File body" do
      with_two_leaf_file { |path| ::File.open(path) { |file| expect_two_leaf_hashes(file) } }
    end

    it "hashes a multi-leaf RetryableFileBody" do
      with_two_leaf_file { |path| expect_two_leaf_hashes(AWS::Core::RetryableFileBody.new(path)) }
    end

    it "hashes a body from its position and leaves it there" do
      file = ::File.tempfile("glacier-offset", &.print("sent-already:payload"))
      ::File.open(file.path) do |opened|
        [::IO::Memory.new("sent-already:payload"), opened].each do |body|
          body.pos = 13
          ctx = fake_context("UploadArchive", body)
          AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
          expected = sha256("payload".to_slice).hexstring
          ctx.request.headers["X-Amz-Content-Sha256"].should eq(expected)
          ctx.request.headers["X-Amz-Sha256-Tree-Hash"].should eq(expected)
          body.pos.should eq(13)
        end
      end
    ensure
      file.try(&.delete)
    end

    it "fills each leaf when reads come back short" do
      with_two_leaf_file { |path| expect_two_leaf_hashes(ShortReadBody.new(path)) }
    end

    # Glacier rejects empty archives with an error that doesn't name the problem.
    it "raises EmptyArchiveError for an empty String body" do
      ctx = fake_context("UploadArchive", "")
      expect_raises(AWS::Glacier::EmptyArchiveError, /at least one byte/) do
        AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
      end
    end

    it "raises EmptyArchiveError for an empty IO::Memory body" do
      ctx = fake_context("UploadArchive", ::IO::Memory.new)
      expect_raises(AWS::Glacier::EmptyArchiveError, /at least one byte/) do
        AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
      end
    end

    it "raises EmptyArchiveError for an empty File body" do
      tmp = ::File.tempfile("glacier-empty-archive")
      begin
        tmp.rewind
        ctx = fake_context("UploadArchive", tmp)
        expect_raises(AWS::Glacier::EmptyArchiveError, /at least one byte/) do
          AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
        end
      ensure
        tmp.close
        ::File.delete(tmp.path)
      end
    end

    it "raises EmptyArchiveError for an empty File body when the caller supplied one header" do
      {"X-Amz-Content-Sha256", "X-Amz-Sha256-Tree-Hash"}.each do |supplied|
        tmp = ::File.tempfile("glacier-empty-archive")
        begin
          ctx = fake_context("UploadArchive", tmp)
          ctx.request.headers[supplied] = "caller-supplied"
          expect_raises(AWS::Glacier::EmptyArchiveError, /at least one byte/) do
            AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
          end
        ensure
          tmp.close
          tmp.delete
        end
      end
    end

    # Glacier requires both checksum headers, which a non-seekable body can't
    # provide; refuse before sending, naming the IO class and both headers.
    it "raises UnsupportedUploadBodyError for a non-seekable IO body" do
      non_seekable = ::IO::Stapled.new(::IO::Memory.new("payload"), ::IO::Memory.new)
      ctx = fake_context("UploadArchive", non_seekable)
      err = expect_raises(AWS::Glacier::UnsupportedUploadBodyError, /non-seekable IO/) do
        AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
      end
      err.message.not_nil!.should contain("UploadArchive")
      err.message.not_nil!.should contain("X-Amz-Content-Sha256")
      err.message.not_nil!.should contain("X-Amz-Sha256-Tree-Hash")
    end

    # Pipes are `IO::FileDescriptor` but `pos` raises.
    it "raises UnsupportedUploadBodyError for a pipe (IO::FileDescriptor without seek)" do
      reader, writer = ::IO.pipe
      begin
        writer.write("payload".to_slice)
        writer.close
        ctx = fake_context("UploadArchive", reader)
        err = expect_raises(AWS::Glacier::UnsupportedUploadBodyError, /non-seekable IO/) do
          AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
        end
        err.message.not_nil!.should contain("UploadArchive")
      ensure
        reader.close rescue nil
      end
    end

    it "leaves a non-seekable IO alone when both headers are already set" do
      non_seekable = ::IO::Stapled.new(::IO::Memory.new("payload"), ::IO::Memory.new)
      ctx = fake_context("UploadArchive", non_seekable)
      ctx.request.headers["X-Amz-Content-Sha256"] = "caller-linear"
      ctx.request.headers["X-Amz-Sha256-Tree-Hash"] = "caller-tree"
      AWS::GlacierMiddleware.new.call(ctx, NEXT_CALL)
      ctx.request.headers["X-Amz-Content-Sha256"].should eq("caller-linear")
      ctx.request.headers["X-Amz-Sha256-Tree-Hash"].should eq("caller-tree")
    end
  end
end

describe "Glacier accountId path default" do
  # Smithy Glacier customization: omitted `accountId` becomes `-` (the caller's account).

  it "uses '-' in the URL path when accountId is nil" do
    StubHTTP.wrap do
      seen_paths = [] of String
      StubHTTP.stub(:post, /glacier\.us-east-1\.amazonaws\.com/).to_return do |req|
        seen_paths << req.path
        ::HTTP::Client::Response.new(201, body: %({"ArchiveId":"a","Location":"/","Checksum":"x"}))
      end
      client = AWS::Glacier::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
      ))
      client.upload_archive(AWS::Glacier::UploadArchiveRequest.new(
        vault_name: "examplevault",
        body: ::IO::Memory.new("payload"),
      ))
      seen_paths.first.should start_with("/-/vaults/examplevault/")
    end
  end
end
