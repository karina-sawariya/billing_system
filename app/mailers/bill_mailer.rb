class BillMailer < ApplicationMailer
  def bill_generated(bill)
    @bill = bill
    @customer = bill.customer

    mail(
      to: @customer.email,
      subject: "Your Bill #{@bill.id} has been generated"
    )
  end
end
