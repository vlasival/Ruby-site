require "test_helper"

class SharesControllerTest < ActionDispatch::IntegrationTest
  test "toggles a share on" do
    person = bills(:one).people.create!(name: "Nina")

    assert_difference("Share.count") do
      post toggle_share_bill_url(bills(:one)), params: { item_id: items(:one).id, person_id: person.id }
    end

    assert_redirected_to bill_url(bills(:one))
  end

  test "toggles a share off" do
    assert_difference("Share.count", -1) do
      post toggle_share_bill_url(bills(:one)), params: { item_id: items(:one).id, person_id: people(:one).id }
    end

    assert_redirected_to bill_url(bills(:one))
  end
end
