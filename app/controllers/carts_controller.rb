class CartsController < ApplicationController
  skip_before_action :authorize, only: %i[ create update destroy ]
  before_action :set_cart, only: %i[ show edit update destroy empty ]

  # GET /carts or /carts.json
  def index
    @carts = Cart.all
  end

  # GET /carts/1 or /carts/1.json
  def show
  end

  # GET /carts/new
  def new
    @cart = Cart.new
  end

  # GET /carts/1/edit
  def edit
  end

  # POST /carts or /carts.json
  def create
    @cart = Cart.new(cart_params)

    respond_to do |format|
      if @cart.save
        format.html { redirect_to @cart, notice: t("flash.success", model: "Cart", action: "creation") }
        format.json { render :show, status: :created, location: @cart }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @cart.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /carts/1 or /carts/1.json
  def update
    respond_to do |format|
      if @cart.update(cart_params)
        format.html { redirect_to @cart, notice: t("flash.success", model: "Cart", action: "updation"), status: :see_other }
        format.json { render :show, status: :ok, location: @cart }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @cart.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /carts/1 or /carts/1.json
  def destroy
    @cart.destroy!

    respond_to do |format|
      format.html { redirect_to carts_path, notice: t("flash.success", model: "Cart", action: "destruction"), status: :see_other }
      format.json { head :no_content }
    end
  end

  # PATCH /carts/1 or /carts/1.json
  def empty
    @cart.line_items.destroy_all
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          :cart,
          partial: "layouts/cart",
          locals: { cart: @cart }
        )
      end
      format.html { redirect_to request.path, notice: t("cart.empty.success"), status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cart
      @cart = Cart.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def cart_params
      params.fetch(:cart, {})
    end
end
