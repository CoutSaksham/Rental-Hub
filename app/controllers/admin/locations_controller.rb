module Admin
  class LocationsController < ApplicationController
    before_action :set_location, only: %i[ show edit update destroy ]
    before_action :ensure_user_is_admin

    # GET /locations or /locations.json
    def index
      @locations = Location.all
    end

    # GET /locations/1 or /locations/1.json
    def show
      @address = @location.address
    end

    # GET /locations/new
    def new
      @location = Location.new
      @location.build_address
    end

    # GET /locations/1/edit
    def edit
      @location.build_address unless @location.address
    end

    # POST /locations or /locations.json
    def create
      @location = Location.new(location_params)

      respond_to do |format|
        if @location.save
          format.html { redirect_to admin_locations_path, notice: "Location was successfully created." }
          format.json { render :show, status: :created, location: @location }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @location.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /locations/1 or /locations/1.json
    def update
      respond_to do |format|
        if @location.update(location_params)
          format.html { redirect_to [ :admin, @location ], notice: "Location was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @location }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @location.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /locations/1 or /locations/1.json
    def destroy
      if @location.destroy
        redirect_to admin_locations_path,
          notice: "Location was successfully destroyed.",
          status: :see_other
      else
        redirect_to admin_locations_path,
          alert: @location.errors.full_messages.to_sentence,
          status: :see_other
      end
    end
    
    def set_default
      @location = Location.find(params[:id])
      @location.set_as_default
      redirect_to [:admin, @location], notice: "Default location updated."
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_location
        @location = Location.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def location_params
        params.expect(location: [ :opening_time, :closing_time, address_attributes: [ :address_line_1, :address_line_2, 
                                                                                      :city, :state, :country, :postal_code ] ])
      end
  end
end
