# frozen_string_literal: true

require "test_helper"

class API::V1::LocationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in accounts(:employee_account)
  end

  test "fetch_locations should answer bad request without types" do
    get fetch_locations_api_v1_locations_path(q: "United", format: :json)

    assert_response :bad_request
  end

  test "fetch_locations should answer bad request with unknown types" do
    get fetch_locations_api_v1_locations_path(q: "United", types: "planet", format: :json)

    assert_response :bad_request
  end
end
