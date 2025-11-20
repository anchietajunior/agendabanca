class AvailabilitiesController < ApplicationController
  before_action :set_availability, only: %i[ show edit update destroy ]

  # GET /availabilities
  def index
    @availabilities = Availability.all
  end

  # GET /availabilities/1
  def show
  end

  # GET /availabilities/new
  def new
    @availability = Availability.new
  end

  # GET /availabilities/1/edit
  def edit
  end

  # POST /availabilities
  def create
    @availability = Availability.new(availability_params)

    if @availability.save
      redirect_to @availability, notice: "Availability was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /availabilities/1
  def update
    if @availability.update(availability_params)
      redirect_to @availability, notice: "Availability was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /availabilities/1
  def destroy
    @availability.destroy!
    redirect_to availabilities_path, notice: "Availability was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_availability
      @availability = Availability.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def availability_params
      params.expect(availability: [ :user_id, :start_time, :end_time ])
    end
end
