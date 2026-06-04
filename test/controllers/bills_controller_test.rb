require "test_helper"

class BillsControllerTest < ActionDispatch::IntegrationTest
  test "shows bill list" do
    get bills_url
    assert_response :success
  end

  test "shows a bill" do
    get bill_url(bills(:one))
    assert_response :success
  end

  test "shows new bill form" do
    get new_bill_url
    assert_response :success
  end

  test "creates a bill" do
    assert_difference("Bill.count") do
      post bills_url, params: { bill: { name: "Cafe", event_date: Date.current, service_amount: 0 } }
    end

    assert_redirected_to bill_url(Bill.last)
  end

  test "shows edit bill form" do
    get edit_bill_url(bills(:one))
    assert_response :success
  end
end
