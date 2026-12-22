require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  test "the health check is up" do
    get rails_health_check_path

    assert_response :success
  end

  test "every page renders with the navigation" do
    %w[/ /story /wedding /weekend /altitude /registry /invites].each do |path|
      get path

      assert_response :success, "#{path} failed"
      assert_select "nav.top-bar a[href='/story']", { text: "Our Story" }, "#{path} has no navigation"
    end
  end
end
