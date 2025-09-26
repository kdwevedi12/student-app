class CoursesController < ApplicationController

  before_action :set_course, only: [:show, :students, :update, :destroy]

  def index
    @courses = Course.all
    render json: @courses
  end

  def create
    @course = Course.new(course_params)
    if @course.save
      render json: { message: "Course create successfully", data: @course }, status: :created
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    if @course.present?
      render json: @course
    else
      render json: { error: "Course not found" }, status: :not_found
    end
  end

  def update
    if @course.update(course_params)
      render json: { message: "Course update successfully", data: @course }
    else
      render json: { errors: @course.errors.full_messages || ["Not found"] }, status: :unprocessable_entity
    end
  end

  def destroy
    if @course.present?
      @course.destroy
      render json: { message: "Course delete successfully" }
    else
      render json: { error: "Not found" }, status: :not_found
    end
  end

  def students
    if @course.present?
      render json: @course.students
    else
      render json: { error: "Course not found" }, status: :not_found
    end
  end

  private

  def set_course
    @course = Course.find_by(id: params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :code)
  end

end
