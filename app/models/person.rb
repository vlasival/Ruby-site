class Person < ApplicationRecord
  COLORS = %w[#ff4f86 #00a896 #f9c74f #4361ee #ff8a00 #6f42c1].freeze

  belongs_to :bill
  has_many :shares, dependent: :destroy
  has_many :items, through: :shares

  before_validation :assign_color, on: :create

  validates :name, presence: true, uniqueness: { scope: :bill_id }
  validates :color, presence: true

  def initials
    name.split.map { |part| part.first }.join.first(2).upcase
  end

  private

  def assign_color
    self.color ||= COLORS[bill.people.count % COLORS.length] if bill
  end
end
