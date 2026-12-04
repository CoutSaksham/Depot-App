class CategoriesController < ApplicationController
  before_action :set_category, only: %i[ show edit update destroy books ]

  # GET /categories or /categories.json
  def index
    @categories = Category.eager_load(:sub_categories)
  end

  # GET /categories/1 or /categories/1.json
  def show
  end

  # GET /categories/new
  def new
    @category = Category.new
  end

  # GET /categories/1/edit
  def edit
  end

  # POST /categories or /categories.json
  def create
    @category = Category.new(category_params)

    respond_to do |format|
      if @category.save
        format.html { redirect_to @category, notice: t("flash.success", model: "Category", action: "creation") }
        format.json { render :show, status: :created, location: @category }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @category.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /categories/1 or /categories/1.json
  def update
    respond_to do |format|
      if @category.update(category_params)
        format.html { redirect_to @category, notice: t("flash.success", model: "Category", action: "updation"), status: :see_other }
        format.json { render :show, status: :ok, location: @category }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @category.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /categories/1 or /categories/1.json
  def destroy
    @category.destroy

    respond_to do |format|
      format.html { redirect_to categories_path, notice: t("flash.success", model: "Category", action: "destruction"), status: :see_other }
      format.json { head :no_content }
    end
  end

  def books
    @products = @category.products + @category.subcategory_products
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_category
      id = params[:id] || params[:category_id]
      @category = Category.find(id)
    end

    # Only allow a list of trusted parameters through.
    def category_params
      params.fetch(:category, {})
    end
end
