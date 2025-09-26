class EnrollmentsController < ApplicationController

  def index
    @enrollments = Enrollment.includes(:student, :course).all
    render json: @enrollments.as_json(include: [:student, :course])
  end

  def create
    @enrollment = Enrollment.new(enrollment_params)
    if @enrollment.save
      render json: { message: "Student enrolled createt successfully", data: @enrollment }, status: :created
    else
      render json: { errors: @enrollment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:student_id, :course_id)
  end

end
