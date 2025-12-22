class Bill < ApplicationRecord
  belongs_to :customer
  has_many :bill_items, dependent: :destroy
  has_many :balance_denominations,dependent: :destroy

  def rounded_total
    total_amount.to_f.floor
  end

  def balance_payable
    paid_amount.to_f - rounded_total
  end
  
end
