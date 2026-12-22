require "test_helper"

class RsvpTest < ActionDispatch::IntegrationTest
  setup do
    @invite = Invite.create!(invites: 2, guests: [ Guest.new(name: "Ada Guest", email: "ada@example.com") ])
  end

  test "a registered email finds its invite, whatever its case" do
    get invites_path(email: " Ada@Example.com ")

    assert_redirected_to edit_invite_path(@invite)
  end

  test "an unknown email shows an alert" do
    get invites_path(email: "nobody@example.com")

    assert_response :success
    assert_select ".callout.alert", /nobody@example.com is not registered/
  end

  test "a guest RSVPs" do
    patch invite_path(@invite), params: { invite: { confirmed: "true", coming: "2", people: "Ada\nBob" } }

    assert_redirected_to root_path
    assert_equal "You have successfully RSVP'd.", flash[:notice]
    @invite.reload
    assert @invite.confirmed
    assert_equal 2, @invite.coming
  end

  test "a guest can't bring more people than invited" do
    patch invite_path(@invite), params: { invite: { confirmed: "true", coming: "3" } }

    assert_redirected_to edit_invite_path(@invite)
    assert_nil @invite.reload.confirmed
  end
end
