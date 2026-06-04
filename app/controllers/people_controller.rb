class PeopleController < ApplicationController
  before_action :set_bill

  def create
    @bill.people.create(person_params)
    redirect_to @bill
  end

  def destroy
    @bill.people.find(params[:id]).destroy
    redirect_to @bill
  end

  private

  def set_bill
    @bill = Bill.find(params[:bill_id])
  end

  def person_params
    params.require(:person).permit(:name)
  end
end
