require "./spec_helper"

# restXml: bucket lifecycle, streaming PutObject and GetObject, and multipart
# upload through TransferManager. Cleanup is best-effort.

if Integration.enabled?
  describe "AWS::S3 integration" do
    client = AWS::S3::Client.new(Integration.config)

    it "round-trips a small object: PutObject → GetObject → bytes-equal" do
      bucket = Integration.unique("crystal-sdk-test")
      payload = "the quick brown fox jumps over the lazy dog\n"

      client.create_bucket(AWS::S3::CreateBucketRequest.new(bucket: bucket))
      begin
        client.put_object(AWS::S3::PutObjectRequest.new(
          bucket: bucket,
          key: "greeting.txt",
          body: ::IO::Memory.new(payload),
          content_length: payload.bytesize.to_i64,
        ))

        # The body is live only inside the block.
        read_back = ""
        client.get_object(AWS::S3::GetObjectRequest.new(
          bucket: bucket, key: "greeting.txt",
        )) do |output|
          read_back = output.body.try(&.gets_to_end) || ""
        end

        read_back.should eq(payload)
      ensure
        client.delete_object(AWS::S3::DeleteObjectRequest.new(bucket: bucket, key: "greeting.txt")) rescue nil
        client.delete_bucket(AWS::S3::DeleteBucketRequest.new(bucket: bucket)) rescue nil
      end
    end

    it "ListObjectsV2 returns the keys we put" do
      bucket = Integration.unique("crystal-sdk-test")
      client.create_bucket(AWS::S3::CreateBucketRequest.new(bucket: bucket))
      begin
        3.times do |i|
          client.put_object(AWS::S3::PutObjectRequest.new(
            bucket: bucket, key: "key-#{i}", body: ::IO::Memory.new("x"),
          ))
        end

        listing = client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: bucket))
        keys = (listing.contents || [] of AWS::S3::Object).compact_map(&.key).sort!
        keys.should eq(["key-0", "key-1", "key-2"])
      ensure
        3.times { |i| client.delete_object(AWS::S3::DeleteObjectRequest.new(bucket: bucket, key: "key-#{i}")) rescue nil }
        client.delete_bucket(AWS::S3::DeleteBucketRequest.new(bucket: bucket)) rescue nil
      end
    end

    it "TransferManager.upload pushes a multi-part object" do
      bucket = Integration.unique("crystal-sdk-test")
      client.create_bucket(AWS::S3::CreateBucketRequest.new(bucket: bucket))
      begin
        # 12 MiB: two 5 MiB parts and a 2 MiB tail.
        payload = Random.new(42).random_bytes(12 * 1024 * 1024)
        manager = AWS::S3::TransferManager.new(client, part_size: 5 * 1024 * 1024, concurrency: 2)

        etag = manager.upload(::IO::Memory.new(payload), bucket: bucket, key: "big.bin")
        etag.should match(/-3"?\z/) # a multipart ETag ends in its part count

        read_back = ""
        client.get_object(AWS::S3::GetObjectRequest.new(bucket: bucket, key: "big.bin")) do |output|
          read_back = output.body.try(&.gets_to_end) || ""
        end
        # Not `eq`: a failure would print both payloads.
        (read_back.to_slice == payload).should be_true
      ensure
        client.delete_object(AWS::S3::DeleteObjectRequest.new(bucket: bucket, key: "big.bin")) rescue nil
        client.delete_bucket(AWS::S3::DeleteBucketRequest.new(bucket: bucket)) rescue nil
      end
    end

    it "wait_until_bucket_exists returns the HeadBucket response of an existing bucket" do
      bucket = Integration.unique("crystal-sdk-test")
      client.create_bucket(AWS::S3::CreateBucketRequest.new(bucket: bucket))
      begin
        result = client.wait_until_bucket_exists(
          AWS::S3::HeadBucketRequest.new(bucket: bucket),
          max_attempts: 3,
          max_wait: 30.seconds,
        )
        result.should be_a(AWS::S3::HeadBucketResponse)
      ensure
        client.delete_bucket(AWS::S3::DeleteBucketRequest.new(bucket: bucket)) rescue nil
      end
    end
  end
end
