class AdminController < ApplicationController
  RECENT_ORDERS_WINDOW = 5

  before_action :ensure_user_is_admin

  def index
    @total_orders = Order.count
    from = params[:from].present? ? Date.parse(params[:from]) : Date.current - RECENT_ORDERS_WINDOW
    to = params[:to].present? ? Date.parse(params[:to]) : Date.current + 1.day

    if to < from
      flash.now[:notice] = "End date cannot be less than start date"
    else
      @recent_orders = Order.by_date(from, to)
    end
  end

  def categories
    @categories = Category.includes(:sub_categories)
    render template: "categories/index"
  end

  private def ensure_user_is_admin
    unless set_current_user&.is_admin?
      redirect_to store_index_path, notice: "You don't have privilege to access this section"
    end
  end
end
