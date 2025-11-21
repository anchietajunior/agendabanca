class DefensesController < ApplicationController
  before_action :set_defense, only: %i[ show edit update destroy add_committee_member create_committee_member_association remove_committee_member ]

  # GET /defenses
  def index
    @defenses = Defense.includes(:thesis, :users, committee_members: :user).order(scheduled_at: :desc)
  end

  # GET /defenses/1
  def show
  end

  # GET /defenses/new
  def new
    @defense = Defense.new
    @theses = Thesis.all.order(:title)
  end

  # GET /defenses/1/edit
  def edit
    @theses = Thesis.all.order(:title)
  end

  # POST /defenses
  def create
    @defense = Defense.new(defense_params)
    @theses = Thesis.all.order(:title)

    if @defense.save
      redirect_to @defense, notice: "Banca avaliativa criada com sucesso."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /defenses/1
  def update
    @theses = Thesis.all.order(:title)

    if @defense.update(defense_params)
      redirect_to @defense, notice: "Banca avaliativa atualizada com sucesso.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /defenses/1
  def destroy
    @defense.destroy!
    redirect_to defenses_path, notice: "Defense was successfully destroyed.", status: :see_other
  end

  # GET /defenses/1/add_committee_member
  def add_committee_member
    @users = User.all.order(:name)
    @available_users = @users.where.not(id: @defense.user_ids)
    @search_query = params[:search]

    if @search_query.present?
      @available_users = @available_users.where("LOWER(name) LIKE ?", "%#{@search_query.downcase}%")
    end

    respond_to do |format|
      format.html { redirect_to @defense }
      format.turbo_stream
      format.json { render json: @available_users.limit(10).map { |u| { id: u.id, name: u.name, email: u.email_address } } }
    end
  end

  # POST /defenses/1/add_committee_member
  def create_committee_member_association
    @user = User.find(params[:user_id])
    @role = params[:role] || "examiner"
    @users = User.all.order(:name)
    @available_users = @users.where.not(id: @defense.user_ids)

    if @defense.users.include?(@user)
      respond_to do |format|
        format.turbo_stream {
          render turbo_stream: turbo_stream.replace("add_committee_member_form", partial: "add_committee_member_form", locals: { defense: @defense, available_users: @available_users, error: "Este membro já está na comissão." })
        }
        format.html { redirect_to @defense, alert: "Este membro já está na comissão." }
      end
      return
    end

    committee_member = @defense.committee_members.build(user: @user, role: @role)

    if committee_member.save
      @defense.reload
      respond_to do |format|
        format.turbo_stream {
          render turbo_stream: [
            turbo_stream.remove("add_committee_member_modal"),
            turbo_stream.replace("defense_committee_members", partial: "defense_committee_members", locals: { defense: @defense }),
            turbo_stream.append("flash", partial: "shared/flash", locals: { message: "Membro da comissão adicionado com sucesso.", type: "notice" })
          ]
        }
        format.html { redirect_to @defense, notice: "Membro da comissão adicionado com sucesso." }
      end
    else
      error_msg = committee_member.errors.full_messages.join(", ")
      respond_to do |format|
        format.turbo_stream {
          render turbo_stream: turbo_stream.replace("add_committee_member_form", partial: "add_committee_member_form", locals: { defense: @defense, available_users: @available_users, error: error_msg })
        }
        format.html { redirect_to @defense, alert: error_msg }
      end
    end
  end

  # DELETE /defenses/1/remove_committee_member
  def remove_committee_member
    @user = User.find(params[:user_id])
    @defense.users.delete(@user)
    @defense.reload

    respond_to do |format|
      format.turbo_stream {
        render turbo_stream: [
          turbo_stream.replace("defense_committee_members", partial: "defense_committee_members", locals: { defense: @defense }),
          turbo_stream.append("flash", partial: "shared/flash", locals: { message: "Membro da comissão removido com sucesso.", type: "notice" })
        ]
      }
      format.html { redirect_to @defense, notice: "Membro da comissão removido com sucesso." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_defense
      @defense = Defense.includes(
        thesis: :advisor,
        users: [],
        committee_members: :user
      ).find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def defense_params
      params.expect(defense: [ :thesis_id, :scheduled_at, :duration_minutes, :location, :status ])
    end
end
