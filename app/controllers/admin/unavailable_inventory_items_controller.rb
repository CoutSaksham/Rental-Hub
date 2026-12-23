module Admin
  class UnavailableInventoryItemsController < ApplicationController
    before_action :set_unavailable_inventory_item, only: %i[ show edit update destroy ]

    # GET /unavailable_inventory_items or /unavailable_inventory_items.json
    def index
      @unavailable_inventory_items = UnavailableInventoryItem.all
    end

    # GET /unavailable_inventory_items/1 or /unavailable_inventory_items/1.json
    def show
    end

    # GET /unavailable_inventory_items/new
    def new
      @unavailable_inventory_item = UnavailableInventoryItem.new
    end

    # GET /unavailable_inventory_items/1/edit
    def edit
    end

    # POST /unavailable_inventory_items or /unavailable_inventory_items.json
    def create
      @unavailable_inventory_item = UnavailableInventoryItem.new(unavailable_inventory_item_params)

      respond_to do |format|
        if @unavailable_inventory_item.save
          format.html { redirect_to admin_inventories_path, notice: "Unavailable inventory item was successfully created." }
          format.json { render :show, status: :created, location: [ :admin, @unavailable_inventory_item ] }
        else
          format.html do
            redirect_to admin_inventories_path,
              alert: @unavailable_inventory_item.errors.full_messages.to_sentence,
              status: :see_other
          end
          format.json { render json: @unavailable_inventory_item.errors, status: :unprocessable_content }
        end 
      end
    end

    # PATCH/PUT /unavailable_inventory_items/1 or /unavailable_inventory_items/1.json
    def update
      respond_to do |format|
        if @unavailable_inventory_item.update(unavailable_inventory_item_params)
          format.html { redirect_to @unavailable_inventory_item, notice: "Unavailable inventory item was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @unavailable_inventory_item }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @unavailable_inventory_item.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /unavailable_inventory_items/1 or /unavailable_inventory_items/1.json
    def destroy
      @unavailable_inventory_item.destroy!

      respond_to do |format|
        format.html { redirect_to unavailable_inventory_items_path, notice: "Unavailable inventory item was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_unavailable_inventory_item
        @unavailable_inventory_item = UnavailableInventoryItem.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def unavailable_inventory_item_params
        params.expect(unavailable_inventory_item: [ :inventory_id, :start, :end, :status ])
      end
  end
end
