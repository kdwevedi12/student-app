class StudentsController < ApplicationController

  before_action :set_student, only: [:show, :courses, :update, :destroy]

  def index
    @students = Student.all
    render json: @students
  end

  def create
    @student = Student.new(student_params)
    if @student.save
      render json: { message: "Student created successfully", data: @student }, status: :created
    else
      render json: { errors: @student.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    if @student
      render json: student
    else
      render json: { error: "Student not found" }, status: :not_found
    end
  end

  def update
    if @student.update(student_params)
      render json: { message: "Student update successfully", data: @student }
    else
      render json: { errors: @student.errors.full_messages || ["Not found"] }, status: :unprocessable_entity
    end
  end

  def destroy
    if @student.present?
      @student.destroy
      render json: { message: "Student delete successfully" }
    else
      render json: { error: "Not found" }, status: :not_found
    end
  end

  def courses
    if @student
      render json: student.courses
    else
      render json: { error: "Student not found" }, status: :not_found
    end
  end

  private

  def set_student
    @student = Student.find_by(id: params[:id])
  end

  def student_params
    params.require(:student).permit(:name, :email)
  end

end
