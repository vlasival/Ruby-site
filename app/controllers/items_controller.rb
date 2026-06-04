class ItemsController < ApplicationController
  before_action :set_bill

  def create
    @bill.items.create(item_params)
    redirect_to @bill
  end

  def update
    @bill.items.find(params[:id]).update(item_params)
    redirect_to @bill
  end

  def destroy
    @bill.items.find(params[:id]).destroy
    redirect_to @bill
  end

  def bulk_create
    created = bulk_items_params[:items_text].to_s.each_line.count do |line|
      item_attributes = parse_item_line(line)
      item_attributes && @bill.items.create(item_attributes).persisted?
    end

    redirect_to @bill, notice: "#{created} item(s) added."
  end

  private

  def set_bill
    @bill = Bill.find(params[:bill_id] || params[:id])
  end

  def item_params
    params.require(:item).permit(:name, :price, :quantity)
  end

  def bulk_items_params
    params.permit(:items_text)
  end

  def parse_item_line(line)
    text = line.strip
    match = text.match(/\A(.+?)\s+([\d\s]+(?:[,.]\d{1,2})?)\z/)
    return if match.blank?

    price = match[2].delete(" ").tr(",", ".").to_d
    return if price.negative?

    { name: match[1].strip, price: price, quantity: 1 }
  end
end
