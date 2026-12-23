module Admin
  class InventoriesController < ApplicationController
    before_action :set_inventory, only: %i[ show edit update destroy ]

    # GET /inventories or /inventories.json
    def index
      @inventories = Inventory.includes(:unavailable_inventory_items).all
    end

    # GET /inventories/1 or /inventories/1.json
    def show
    end

    # GET /inventories/new
    def new
      @inventory = Inventory.new
      set_locations
      set_equipments
    end

    # GET /inventories/1/edit
    def edit
      set_locations
      set_equipments
    end

    # POST /inventories or /inventories.json
    def create
      @inventory = Inventory.new(inventory_params)

      respond_to do |format|
        if @inventory.save
          format.html { redirect_to [ :admin, @inventory ], notice: "Inventory was successfully created." }
          format.json { render :show, status: :created, location: [ :admin, @inventory ] }
        else
          set_locations
          set_equipments
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @inventory.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /inventories/1 or /inventories/1.json
    def update
      respond_to do |format|
        if @inventory.update(inventory_params)
          format.html { redirect_to [ :admin, @inventory ], notice: "Inventory was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: [ :admin, @inventory ] }
        else
          set_locations
          set_equipments
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @inventory.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /inventories/1 or /inventories/1.json
    def destroy
      @inventory.destroy!

      respond_to do |format|
        format.html { redirect_to admin_inventories_path, notice: "Inventory was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_inventory
        @inventory = Inventory.find(params.expect(:id))
      end

      def set_locations
        @locations = Location.includes(:address).all
      end

      def set_equipments
        @equipments = Equipment.all
      end

      # Only allow a list of trusted parameters through.
      def inventory_params
        params.expect(inventory: [ :location_id, :equipment_id ])
      end
  end
end
