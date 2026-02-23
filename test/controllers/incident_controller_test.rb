require "test_helper"

class IncidentControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get incident_index_url
    assert_response :success
  end

  test "should get new" do
    get incident_new_url
    assert_response :success
  end

  test "should get creat" do
    get incident_creat_url
    assert_response :success
  end

  test "should get show" do
    get incident_show_url
    assert_response :success
  end

  test "should get edit" do
    get incident_edit_url
    assert_response :success
  end

  test "should get update" do
    get incident_update_url
    assert_response :success
  end

  test "should get destroy" do
    get incident_destroy_url
    assert_response :success
  end
end
