require "test_helper"

class AdminTest < ActionDispatch::IntegrationTest
  test "the admin pages need the password" do
    get results_invites_path
    assert_response :unauthorized

    get import_invites_path
    assert_response :unauthorized

    post batch_invites_path
    assert_response :unauthorized

    get results_invites_path, headers: auth(password: "wrong")
    assert_response :unauthorized
  end

  test "importing a CSV creates invites with their guests" do
    assert_difference -> { Invite.count } => 2, -> { Guest.count } => 3 do
      post batch_invites_path, params: { csv: fixture_file_upload("invites.csv", "text/csv") }, headers: auth
    end

    assert_redirected_to results_invites_path
    assert_equal %w[ada@example.com bob@example.com], Invite.find_by(invites: 2).guests.order(:name).pluck(:email)
  end

  test "a bad CSV imports nothing" do
    assert_no_difference -> { Invite.count } do
      post batch_invites_path, params: { csv: fixture_file_upload("invites_missing_count.csv", "text/csv") },
                               headers: auth
    end
    assert_redirected_to import_invites_path
    assert_match(/Nothing was imported/, flash[:alert])

    post batch_invites_path, params: { csv: "not a file" }, headers: auth
    assert_redirected_to import_invites_path
  end

  test "the results escape what guests typed" do
    Invite.create!(invites: 1, confirmed: true, coming: 1, people: "<script>alert(1)</script>\nBob",
                   guests: [ Guest.new(name: "Ada Guest", email: "ada@example.com") ])

    get results_invites_path, headers: auth

    assert_response :success
    assert_includes response.body, "&lt;script&gt;alert(1)&lt;/script&gt;<br>Bob"
    assert_not_includes response.body, "<script>alert(1)</script>"
  end

  private

  def auth(username: "admin", password: "password")
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials(username, password) }
  end
end
