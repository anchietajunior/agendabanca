class AvailabilitiesController < ApplicationController
  before_action :set_availability, only: %i[ show edit update destroy ]
  before_action :ensure_ownership, only: %i[ show edit update destroy ]

  # GET /availabilities
  def index
    @availabilities = Current.user.availabilities.order(start_time: :asc)
  end

  # GET /availabilities/1
  def show
  end

  # GET /availabilities/new
  def new
    @availability = Current.user.availabilities.build
  end

  # GET /availabilities/1/edit
  def edit
  end

  # POST /availabilities
  def create
    @availability = Current.user.availabilities.build(availability_params)

    if @availability.save
      redirect_to @availability, notice: "Disponibilidade criada com sucesso."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /availabilities/1
  def update
    if @availability.update(availability_params)
      redirect_to @availability, notice: "Disponibilidade atualizada com sucesso.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /availabilities/1
  def destroy
    @availability.destroy!
    redirect_to availabilities_path, notice: "Disponibilidade excluída com sucesso.", status: :see_other
  end

  # GET /availabilities/calendar
  def calendar
    @week_start = params[:week_start] ? Date.parse(params[:week_start]) : Date.current.beginning_of_week
    @week_end = @week_start.end_of_week
    @existing_availabilities = Current.user.availabilities.where(
      start_time: @week_start.beginning_of_day..@week_end.end_of_day
    )
  end

  # POST /availabilities/create_from_calendar
  def create_from_calendar
    blocks = params[:blocks] || []
    created_count = 0
    skipped_count = 0
    errors = []

    blocks.each do |block|
      start_time_str = block[:start_time]
      next if start_time_str.blank?
      
      start_time = Time.zone.parse(start_time_str)
      end_time = start_time + 30.minutes
      
      # Verificar se já existe uma disponibilidade para este bloco
      existing = Current.user.availabilities.where(
        start_time: start_time,
        end_time: end_time
      ).exists?
      
      if existing
        skipped_count += 1
        next
      end
      
      availability = Current.user.availabilities.build(
        start_time: start_time,
        end_time: end_time
      )

      if availability.save
        created_count += 1
      else
        errors << availability.errors.full_messages.join(", ")
      end
    end

    messages = []
    messages << "#{created_count} disponibilidade(s) criada(s) com sucesso." if created_count > 0
    messages << "#{skipped_count} bloco(s) já existente(s) foram ignorados." if skipped_count > 0
    
    if errors.empty?
      redirect_to availabilities_path, notice: messages.join(" ")
    else
      redirect_to calendar_availabilities_path, alert: "Alguns blocos não puderam ser salvos: #{errors.join('; ')}"
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_availability
      @availability = Availability.find(params.expect(:id))
    end

    def ensure_ownership
      unless @availability.user == Current.user
        redirect_to availabilities_path, alert: "Você não tem permissão para acessar esta disponibilidade."
      end
    end

    # Only allow a list of trusted parameters through.
    def availability_params
      params.expect(availability: [ :start_time, :end_time ])
    end
end
