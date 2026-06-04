class BillsController < ApplicationController
  before_action :set_bill, only: [ :edit, :update, :destroy ]

  def index
    @bills = Bill.order(created_at: :desc)
  end

  def show
    @bill = Bill.includes(:people, items: :people).find(params[:id])
    @person = Person.new
    @item = Item.new(quantity: 1)
  end

  def new
    @bill = Bill.new(event_date: Date.current)
  end

  def edit
  end

  def create
    @bill = Bill.new(bill_params)

    if @bill.save
      redirect_to @bill, notice: "Check created. Add people and items."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @bill.update(bill_params)
      redirect_to @bill, notice: "Check updated."
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @bill.destroy
    redirect_to bills_path, notice: "Check deleted."
  end

  private

  def set_bill
    @bill = Bill.find(params[:id])
  end

  def bill_params
    params.require(:bill).permit(:name, :event_date, :service_amount)
  end
end
