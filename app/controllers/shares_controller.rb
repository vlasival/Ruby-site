class SharesController < ApplicationController
  def toggle
    bill = Bill.find(params[:id])
    item = bill.items.find(params[:item_id])
    person = bill.people.find(params[:person_id])
    share = Share.find_by(item: item, person: person)

    if share
      share.destroy
    else
      Share.create!(item: item, person: person)
    end

    redirect_to bill
  end
end
