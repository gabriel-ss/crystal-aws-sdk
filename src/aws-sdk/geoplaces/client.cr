require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GeoPlaces
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "geo-places", sdk_id: "Geo Places")
    end

    private RETRYABLE_ERRORS_AUTOCOMPLETE   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GEOCODE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPLACE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REVERSEGEOCODE = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHNEARBY   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHTEXT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SUGGEST        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # `Autocomplete` completes potential places and addresses as the user
    # types, based on the partial input. The API enhances the efficiency and
    # accuracy of address by completing query based on a few entered
    # keystrokes. It helps you by completing partial queries with valid
    # address completion. Also, the API supports the filtering of results
    # based on geographic location, country, or specific place types, and
    # can be tailored using optional parameters like language and political
    # views. Not supported in `ap-southeast-1` and `ap-southeast-5` regions
    # for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # For more information, see
    # [Autocomplete](https://docs.aws.amazon.com/location/latest/developerguide/autocomplete.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation autocomplete, "Autocomplete", ::AWS::GeoPlaces::AutocompleteRequest, ::AWS::GeoPlaces::AutocompleteResponse, "POST", "/v2/autocomplete", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_AUTOCOMPLETE}

    # `Geocode` converts a textual address or place into geographic
    # coordinates. You can obtain geographic coordinates, address component,
    # and other related information. It supports flexible queries, including
    # free-form text or structured queries with components like street
    # names, postal codes, and regions. The Geocode API can also provide
    # additional features such as time zone information and the inclusion of
    # political views. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # For more information, see
    # [Geocode](https://docs.aws.amazon.com/location/latest/developerguide/geocode.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation geocode, "Geocode", ::AWS::GeoPlaces::GeocodeRequest, ::AWS::GeoPlaces::GeocodeResponse, "POST", "/v2/geocode", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GEOCODE}

    # `GetPlace` finds a place by its unique ID. A `PlaceId` is returned by
    # other place operations.
    #
    # For more information, see
    # [GetPlace](https://docs.aws.amazon.com/location/latest/developerguide/get-place.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_place, "GetPlace", ::AWS::GeoPlaces::GetPlaceRequest, ::AWS::GeoPlaces::GetPlaceResponse, "GET", "/v2/place/{PlaceId}", path_shape: "GetPlaceRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPLACE}

    # `ReverseGeocode` converts geographic coordinates into a human-readable
    # address or place. You can obtain address component, and other related
    # information such as place type, category, street information. The
    # Reverse Geocode API supports filtering to on place type so that you
    # can refine result based on your need. Also, The Reverse Geocode API
    # can also provide additional features such as time zone information and
    # the inclusion of political views.
    #
    # For more information, see [Reverse
    # Geocode](https://docs.aws.amazon.com/location/latest/developerguide/reverse-geocode.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation reverse_geocode, "ReverseGeocode", ::AWS::GeoPlaces::ReverseGeocodeRequest, ::AWS::GeoPlaces::ReverseGeocodeResponse, "POST", "/v2/reverse-geocode", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REVERSEGEOCODE}

    # `SearchNearby` queries for points of interest within a radius from a
    # central coordinates, returning place results with optional filters
    # such as categories, business chains, food types and more. The API
    # returns details such as a place name, address, phone, category, food
    # type, contact, opening hours. Also, the API can return phonemes, time
    # zones and more based on requested parameters. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # For more information, see [Search
    # Nearby](https://docs.aws.amazon.com/location/latest/developerguide/search-nearby.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation search_nearby, "SearchNearby", ::AWS::GeoPlaces::SearchNearbyRequest, ::AWS::GeoPlaces::SearchNearbyResponse, "POST", "/v2/search-nearby", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHNEARBY}

    # `SearchText` searches for geocode and place information. You can then
    # complete a follow-up query suggested from the `Suggest` API via a
    # query id.
    #
    # For more information, see [Search
    # Text](https://docs.aws.amazon.com/location/latest/developerguide/search-text.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation search_text, "SearchText", ::AWS::GeoPlaces::SearchTextRequest, ::AWS::GeoPlaces::SearchTextResponse, "POST", "/v2/search-text", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHTEXT}

    # `Suggest` provides intelligent predictions or recommendations based on
    # the user's input or context, such as relevant places, points of
    # interest, query terms or search category. It is designed to help users
    # find places or point of interests candidates or identify a follow on
    # query based on incomplete or misspelled queries. It returns a list of
    # possible matches or refinements that can be used to formulate a more
    # accurate query. Users can select the most appropriate suggestion and
    # use it for further searching. The API provides options for filtering
    # results by location and other attributes, and allows for additional
    # features like phonemes and timezones. The response includes refined
    # query terms and detailed place information.
    #
    # For more information, see
    # [Suggest](https://docs.aws.amazon.com/location/latest/developerguide/suggest.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation suggest, "Suggest", ::AWS::GeoPlaces::SuggestRequest, ::AWS::GeoPlaces::SuggestResponse, "POST", "/v2/suggest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SUGGEST}

    OPERATIONS = {
      {name: :autocomplete, input: AutocompleteRequest, output: AutocompleteResponse, kind: :request},
      {name: :geocode, input: GeocodeRequest, output: GeocodeResponse, kind: :request},
      {name: :get_place, input: GetPlaceRequest, output: GetPlaceResponse, kind: :request},
      {name: :reverse_geocode, input: ReverseGeocodeRequest, output: ReverseGeocodeResponse, kind: :request},
      {name: :search_nearby, input: SearchNearbyRequest, output: SearchNearbyResponse, kind: :request},
      {name: :search_text, input: SearchTextRequest, output: SearchTextResponse, kind: :request},
      {name: :suggest, input: SuggestRequest, output: SuggestResponse, kind: :request},
    }
  end
end
