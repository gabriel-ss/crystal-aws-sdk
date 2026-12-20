require "./spec_helper"

# restJson1: an API with a resource and a method, addressed through
# URI labels (one, two and three per path), and a modeled error.

if Integration.enabled?
  describe "AWS::APIGateway integration" do
    client = AWS::APIGateway::Client.new(Integration.config)

    it "creates an API with a resource and a method, and deletes it" do
      name = Integration.unique("crystal-sdk-test")
      id = client.create_rest_api(name: name, description: "crystal sdk", tags: {"suite" => "crystal-sdk"}).id.not_nil!
      begin
        client.get_rest_api(rest_api_id: id).name.should eq(name)

        root = client.get_resources(rest_api_id: id).items.not_nil!.find! { |r| r.path == "/" }
        child = client.create_resource(rest_api_id: id, parent_id: root.id.not_nil!, path_part: "items")
        child.path.should eq("/items")

        child_id = child.id.not_nil!
        client.put_method(rest_api_id: id, resource_id: child_id, http_method: "GET", authorization_type: "NONE")
        client.get_method(rest_api_id: id, resource_id: child_id, http_method: "GET").http_method.should eq("GET")
      ensure
        client.delete_rest_api(rest_api_id: id) rescue nil
      end
    end

    it "raises NotFoundException for an unknown API" do
      expect_raises(AWS::APIGateway::NotFoundException) do
        client.get_rest_api(rest_api_id: "missing0000")
      end
    end
  end
end
