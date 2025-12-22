class DenominationsController < ApplicationController
  def index
    @denominations = Denomination
                       .where("available_count > 0")
                       .order(value: :desc)
  end
end
