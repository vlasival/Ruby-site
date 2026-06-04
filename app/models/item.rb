class Item < ApplicationRecord
  belongs_to :bill
  has_many :shares, dependent: :destroy
  has_many :people, through: :shares

  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  def total_price
    price * quantity
  end

  def shared_with?(person)
    people.any? { |shared_person| shared_person.id == person.id }
  end

  def amount_for(person)
    return 0.to_d unless shared_with?(person)

    total_price / people.size
  end
end
