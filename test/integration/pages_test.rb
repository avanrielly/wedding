require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  test "the health check is up" do
    get rails_health_check_path

    assert_response :success
  end

  test "older browsers and link preview bots get the page" do
    iphone_8 = "Mozilla/5.0 (iPhone; CPU iPhone OS 16_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) " \
               "Version/16.6 Mobile/15E148 Safari/604.1"
    link_preview = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_1) AppleWebKit/601.2.4 (KHTML, like Gecko) " \
                   "Version/9.0.1 Safari/601.2.4 facebookexternalhit/1.1 Facebot Twitterbot/1.0"

    [ iphone_8, link_preview ].each do |user_agent|
      get root_path, headers: { "User-Agent" => user_agent }

      assert_response :success, user_agent
    end
  end

  test "every page renders with the navigation" do
    %w[/ /story /wedding /weekend /altitude /registry /invites].each do |path|
      get path

      assert_response :success, "#{path} failed"
      assert_select "nav.top-bar a[href='/story']", { text: "Our Story" }, "#{path} has no navigation"
    end
  end
end
