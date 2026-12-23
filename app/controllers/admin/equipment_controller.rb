module Admin
  class EquipmentController < ApplicationController
    before_action :set_equipment, only: %i[ show edit update destroy ]
    before_action :ensure_user_is_admin
    # GET /equipment or /equipment.json
    def index
      @equipment = Equipment.all
    end

    # GET /equipment/1 or /equipment/1.json
    def show
    end

    # GET /equipment/new
    def new
      @equipment = Equipment.new
    end

    # GET /equipment/1/edit
    def edit
    end

    # POST /equipment or /equipment.json
    def create
      @equipment = Equipment.new(equipment_params)

      respond_to do |format|
        if @equipment.save
          format.html { redirect_to [ :admin, @equipment ], notice: "Equipment was successfully created." }
          format.json { render :show, status: :created, location: [ :admin, @equipment ] }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @equipment.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /equipment/1 or /equipment/1.json
    def update
      respond_to do |format|
        if @equipment.update(equipment_params)
          format.html { redirect_to [ :admin, @equipment ], notice: "Equipment was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: [ :admin, @equipment ] }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @equipment.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /equipment/1 or /equipment/1.json
    def destroy
      respond_to do |format|
        if @equipment.destroy
          format.html { redirect_to admin_equipment_index_path, notice: "Equipment was successfully destroyed.", status: :see_other }
          format.json { head :no_content }
        else
          format.html do
            redirect_to admin_equipment_index_path,
              alert: @equipment.errors.full_messages.to_sentence,
              status: :see_other
          end
          format.json { render json: @equipment.errors, status: :unprocessable_content }
        end
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_equipment
        @equipment = Equipment.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def equipment_params
        params.expect(equipment: [ :name, :price_per_day, :category, :add_on, :deposit ])
      end
  end
end
