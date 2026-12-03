# frozen_string_literal: true

require "test_helper"

class ATS::PlacementsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @current_account = accounts(:employee_account)
    sign_in @current_account
  end

  test "fetch_pipeline_placements should work" do
    get ats_position_fetch_pipeline_placements_path(
      position_id: positions(:ruby_position).id,
      stage: position_stages(:ruby_position_contacted).name
    )

    assert_response :success
    assert_includes response.body, "Sam Smith"
  end

  test "create should disqualify a suggested candidate with the chosen reason" do
    reason = disqualify_reasons(:no_reply_toughbyte)

    assert_difference "Placement.count" do
      post ats_candidate_placements_path(
        candidates(:jane),
        position_id: positions(:ruby_position).id
      ), params: { suggestion_disqualify_reason: "disqualified", disqualify_reason_id: reason.id }
    end

    assert_response :success
    assert_equal Placement.last.disqualify_reason, reason
  end
end
