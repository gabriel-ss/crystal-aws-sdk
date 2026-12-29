require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GeoMaps
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "geo-maps", sdk_id: "Geo Maps")
    end

    private RETRYABLE_ERRORS_GETSTATICMAP = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTILE      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # `GetGlyphs` returns the map's glyphs.
    #
    # For more information, see [Style labels with
    # glyphs](https://docs.aws.amazon.com/location/latest/developerguide/styling-labels-with-glyphs.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_glyphs, "GetGlyphs", ::AWS::GeoMaps::GetGlyphsRequest, ::AWS::GeoMaps::GetGlyphsResponse, "GET", "/v2/glyphs/{FontStack}/{FontUnicodeRange}", path_shape: "GetGlyphsRequest", decode: :response

    # `GetSprites` returns the map's sprites.
    #
    # For more information, see [Style iconography with
    # sprites](https://docs.aws.amazon.com/location/latest/developerguide/styling-iconography-with-sprites.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_sprites, "GetSprites", ::AWS::GeoMaps::GetSpritesRequest, ::AWS::GeoMaps::GetSpritesResponse, "GET", "/v2/styles/{Style}/{ColorScheme}/{Variant}/sprites/{FileName}", path_shape: "GetSpritesRequest", decode: :response

    # `GetStaticMap` provides high-quality static map images with
    # customizable options. You can modify the map's appearance and overlay
    # additional information. It's an ideal solution for applications
    # requiring tailored static map snapshots. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # For more information, see the following topics in the *Amazon Location
    # Service Developer Guide*:
    #
    # - [Static
    #   maps](https://docs.aws.amazon.com/location/latest/developerguide/static-maps.html)
    # - [Customize static
    #   maps](https://docs.aws.amazon.com/location/latest/developerguide/customizing-static-maps.html)
    # - [Overlay on the static
    #   map](https://docs.aws.amazon.com/location/latest/developerguide/overlaying-static-map.html)
    rest_operation get_static_map, "GetStaticMap", ::AWS::GeoMaps::GetStaticMapRequest, ::AWS::GeoMaps::GetStaticMapResponse, "GET", "/v2/static/{FileName}", path_shape: "GetStaticMapRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSTATICMAP}

    # `GetStyleDescriptor` returns information about the style.
    #
    # For more information, see [Style dynamic
    # maps](https://docs.aws.amazon.com/location/latest/developerguide/styling-dynamic-maps.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_style_descriptor, "GetStyleDescriptor", ::AWS::GeoMaps::GetStyleDescriptorRequest, ::AWS::GeoMaps::GetStyleDescriptorResponse, "GET", "/v2/styles/{Style}/descriptor", path_shape: "GetStyleDescriptorRequest", decode: :response

    # `GetTile` returns a tile. Map tiles are used by clients to render a
    # map. They're addressed using a grid arrangement with an X coordinate,
    # Y coordinate, and Z (zoom) level.
    #
    # For more information, see
    # [Tiles](https://docs.aws.amazon.com/location/latest/developerguide/tiles.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_tile, "GetTile", ::AWS::GeoMaps::GetTileRequest, ::AWS::GeoMaps::GetTileResponse, "GET", "/v2/tiles/{Tileset}/{Z}/{X}/{Y}", path_shape: "GetTileRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTILE}

    OPERATIONS = {
      {name: :get_glyphs, input: GetGlyphsRequest, output: GetGlyphsResponse, kind: :request},
      {name: :get_sprites, input: GetSpritesRequest, output: GetSpritesResponse, kind: :request},
      {name: :get_static_map, input: GetStaticMapRequest, output: GetStaticMapResponse, kind: :request},
      {name: :get_style_descriptor, input: GetStyleDescriptorRequest, output: GetStyleDescriptorResponse, kind: :request},
      {name: :get_tile, input: GetTileRequest, output: GetTileResponse, kind: :request},
    }
  end
end
