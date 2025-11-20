class DefensesController < ApplicationController
  before_action :set_defense, only: %i[ show edit update destroy ]

  # GET /defenses
  def index
    @defenses = Defense.all
  end

  # GET /defenses/1
  def show
  end

  # GET /defenses/new
  def new
    @defense = Defense.new
  end

  # GET /defenses/1/edit
  def edit
  end

  # POST /defenses
  def create
    @defense = Defense.new(defense_params)

    if @defense.save
      redirect_to @defense, notice: "Defense was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /defenses/1
  def update
    if @defense.update(defense_params)
      redirect_to @defense, notice: "Defense was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /defenses/1
  def destroy
    @defense.destroy!
    redirect_to defenses_path, notice: "Defense was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_defense
      @defense = Defense.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def defense_params
      params.expect(defense: [ :thesis_id, :scheduled_at, :duration_minutes, :location, :status ])
    end
end
