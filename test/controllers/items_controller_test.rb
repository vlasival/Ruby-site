require "test_helper"

class ItemsControllerTest < ActionDispatch::IntegrationTest
  test "creates an item" do
    assert_difference("Item.count") do
      post bill_items_url(bills(:one)), params: { item: { name: "Soup", price: 12.50, quantity: 1 } }
    end

    assert_redirected_to bill_url(bills(:one))
  end

  test "updates an item" do
    patch bill_item_url(bills(:one), items(:one)), params: { item: { name: "Big Soup", price: 15, quantity: 2 } }

    assert_redirected_to bill_url(bills(:one))
    assert_equal "Big Soup", items(:one).reload.name
  end

  test "destroys an item" do
    assert_difference("Item.count", -1) do
      delete bill_item_url(bills(:one), items(:one))
    end

    assert_redirected_to bill_url(bills(:one))
  end

  test "bulk creates items from text" do
    assert_difference("Item.count", 2) do
      post bulk_items_bill_url(bills(:one)), params: { items_text: "Pasta 10.50\nTea 3" }
    end

    assert_redirected_to bill_url(bills(:one))
  end
end
