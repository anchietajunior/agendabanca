class ThesesController < ApplicationController
  before_action :set_thesis, only: %i[ show edit update destroy add_student create_student_association remove_student ]

  # GET /theses
  def index
    @theses = Thesis.all
  end

  # GET /theses/1
  def show
  end

  # GET /theses/new
  def new
    @thesis = Thesis.new
    @advisors = User.all.order(:name)
  end

  # GET /theses/1/edit
  def edit
    @advisors = User.all.order(:name)
  end

  # POST /theses
  def create
    @thesis = Thesis.new(thesis_params)
    @advisors = User.all.order(:name)

    if @thesis.save
      redirect_to @thesis, notice: "Thesis was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /theses/1
  def update
    @advisors = User.all.order(:name)
    
    if @thesis.update(thesis_params)
      redirect_to @thesis, notice: "Thesis was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /theses/1
  def destroy
    @thesis.destroy!
    redirect_to theses_path, notice: "Thesis was successfully destroyed.", status: :see_other
  end

  # GET /theses/1/add_student
  def add_student
    @students = Student.all.order(:name)
    @available_students = @students.where.not(id: @thesis.student_ids)
    @search_query = params[:search]
    
    if @search_query.present?
      @available_students = @available_students.where("LOWER(name) LIKE ?", "%#{@search_query.downcase}%")
    end
    
    respond_to do |format|
      format.html { redirect_to @thesis }
      format.turbo_stream
      format.json { render json: @available_students.limit(10).map { |s| { id: s.id, name: s.name, registration_number: s.registration_number } } }
    end
  end

  # POST /theses/1/add_student
  def create_student_association
    @student = Student.find(params[:student_id])
    @students = Student.all.order(:name)
    @available_students = @students.where.not(id: @thesis.student_ids)
    
    if @thesis.students.count >= 2
      respond_to do |format|
        format.turbo_stream { 
          render turbo_stream: turbo_stream.replace("add_student_form", partial: "add_student_form", locals: { thesis: @thesis, available_students: @available_students, error: "Uma tese pode ter no máximo 2 estudantes." })
        }
        format.html { redirect_to @thesis, alert: "Uma tese pode ter no máximo 2 estudantes." }
      end
      return
    end

    if @thesis.students.include?(@student)
      respond_to do |format|
        format.turbo_stream { 
          render turbo_stream: turbo_stream.replace("add_student_form", partial: "add_student_form", locals: { thesis: @thesis, available_students: @available_students, error: "Este estudante já está associado à tese." })
        }
        format.html { redirect_to @thesis, alert: "Este estudante já está associado à tese." }
      end
      return
    end

    @thesis.students << @student
    @thesis.reload
    
    respond_to do |format|
      format.turbo_stream { 
        render turbo_stream: [
          turbo_stream.remove("add_student_modal"),
          turbo_stream.replace("thesis_students", partial: "thesis_students", locals: { thesis: @thesis }),
          turbo_stream.append("flash", partial: "shared/flash", locals: { message: "Estudante adicionado com sucesso.", type: "notice" })
        ]
      }
      format.html { redirect_to @thesis, notice: "Estudante adicionado com sucesso." }
    end
  end

  # DELETE /theses/1/remove_student
  def remove_student
    @student = Student.find(params[:student_id])
    @thesis.students.delete(@student)
    @thesis.reload
    
    respond_to do |format|
      format.turbo_stream {
        render turbo_stream: [
          turbo_stream.replace("thesis_students", partial: "thesis_students", locals: { thesis: @thesis }),
          turbo_stream.append("flash", partial: "shared/flash", locals: { message: "Estudante removido com sucesso.", type: "notice" })
        ]
      }
      format.html { redirect_to @thesis, notice: "Estudante removido com sucesso." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_thesis
      @thesis = Thesis.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def thesis_params
      params.expect(thesis: [ :advisor_id, :title, :description, :thesis_type, :status ])
    end
end
