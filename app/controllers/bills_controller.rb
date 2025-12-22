class BillsController < ApplicationController
  before_action :load_form_data, only: [:new, :create]

  def index
    if params[:customer_id].present?
      @customer = Customer.find(params[:customer_id])
      @bills = @customer.bills.order(created_at: :desc)
    else
      @bills = Bill.includes(:customer).order(created_at: :desc)
    end
  end

  def new
  end

  def create
    if params[:paid_amount].blank?
      flash.now[:error] = "cash paid amount cannot be blank"
      render :new
      return
    end

    customer = find_or_create_customer
    bill = create_bill(customer)
    total = create_bill_items(bill)

    ActiveRecord::Base.transaction do
      update_bill_amounts(bill, total)
      calculate_balance_denominations(bill)
    end
    BillMailer.bill_generated(bill).deliver_later
    redirect_to bill_path(bill)
  end

  def show
    @bill = Bill.find(params[:id])
    @total_without_tax = @bill.bill_items.sum(:price)
    @total_tax_payable = @bill.bill_items.sum(:tax_amount)
  end

  private
  
  def load_form_data
    @products = Product.all
    @denominations = Denomination
                      .where("available_count > 0")
                      .order(value: :desc)
  end

  def find_or_create_customer
    Customer.find_or_create_by(email: params[:email])
  end

  def create_bill(customer)
    customer.bills.create(
      paid_amount: params[:paid_amount]
    )
  end

  def create_bill_items(bill)
    total = 0

    params[:items].each do |item|
      product = Product.find_by(product_code: item[:product_code])
      quantity = item[:quantity].to_i

      price = product.price * quantity
      tax = (price * product.tax_percentage) / 100
      final_price = price + tax

      if product.available_stock < quantity
        raise ActiveRecord::Rollback, "Insufficient stock for #{product.product_code}"
      end

      bill.bill_items.create(
        product: product,
        quantity: quantity,
        price: price,
        tax_amount: tax,
        total_price: final_price
      )
      product.update!(
        available_stock: product.available_stock - quantity
      )
      
      total += final_price
    end
    total
  end

  def update_bill_amounts(bill, total)
    bill.update!(
      total_amount: total,
      balance_amount: bill.paid_amount - total
    )
  end

  def calculate_balance_denominations(bill)
    bill.balance_denominations.destroy_all

    balance = bill.balance_payable.to_i

    denominations = Denomination
                      .where("available_count > 0")
                      .order(value: :desc)

    denominations.each do |d|
      break if balance <= 0

      required = balance / d.value
      usable   = [required, d.available_count].min
      next if usable <= 0

      bill.balance_denominations.create!(
        value: d.value,
        count: usable
      )

      d.update!(available_count: d.available_count - usable)

      balance -= usable * d.value
    end
  end

end
