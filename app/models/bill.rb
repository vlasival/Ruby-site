class Bill < ApplicationRecord
  has_many :people, dependent: :destroy
  has_many :items, dependent: :destroy

  validates :name, presence: true
  validates :event_date, presence: true
  validates :service_amount, numericality: { greater_than_or_equal_to: 0 }

  def subtotal
    items.sum(&:total_price)
  end

  def grand_total
    subtotal + service_amount
  end

  def totals
    people.index_with do |person|
      base = items.sum { |item| item.amount_for(person) }
      service = subtotal.positive? ? (service_amount * base / subtotal) : 0.to_d

      {
        base: base,
        service: service,
        total: base + service
      }
    end
  end

  def unassigned_items
    items.select { |item| item.shares.empty? }
  end
end
