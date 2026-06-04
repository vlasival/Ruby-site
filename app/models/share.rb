class Share < ApplicationRecord
  belongs_to :item
  belongs_to :person

  validates :person_id, uniqueness: { scope: :item_id }
  validate :person_and_item_belong_to_same_bill

  private

  def person_and_item_belong_to_same_bill
    return if person.blank? || item.blank? || person.bill_id == item.bill_id

    errors.add(:person, "must belong to the same bill as the item")
  end
end
