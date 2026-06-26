class ProgressController < ApplicationController
  before_action :authenticate_user
  def index
    Rails.logger.info "Calculating user progress"

    total_questions = Question.count
    solved_questions = Question.where(status: "Solved").count

    progress =
      if total_questions.zero?
        0
      else
        ((solved_questions.to_f / total_questions) * 100).round(2)
      end

    Rails.logger.info "Progress calculated: #{progress}%"

    render json: {
      total_questions: total_questions,
      solved_questions: solved_questions,
      progress_percentage: progress
    }
  end
end