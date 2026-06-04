module MoneyHelper
  def money(amount)
    number_to_currency(amount, unit: "₽", precision: 2, separator: ".", delimiter: " ", format: "%n %u")
  end
end
