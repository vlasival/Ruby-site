require "test_helper"

class PeopleControllerTest < ActionDispatch::IntegrationTest
  test "creates a person" do
    assert_difference("Person.count") do
      post bill_people_url(bills(:one)), params: { person: { name: "Nina" } }
    end

    assert_redirected_to bill_url(bills(:one))
  end

  test "destroys a person" do
    assert_difference("Person.count", -1) do
      delete bill_person_url(bills(:one), people(:one))
    end

    assert_redirected_to bill_url(bills(:one))
  end
end
