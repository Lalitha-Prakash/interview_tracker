class QuestionsController < ApplicationController
before_action :authenticate_user
  def index
  topic = Topic.find(params[:topic_id])
  render json: topic.questions
end

  def show
    render json: Question.find(params[:id])
  end

  def create
    question = Question.new(question_params)

    if question.save
      render json: question, status: :created
    else
      render json: question.errors, status: :unprocessable_entity
    end
  end

  def update
    question = Question.find(params[:id])

    if question.update(question_params)
      render json: question
    else
      render json: question.errors, status: :unprocessable_entity
    end
  end

  def destroy
    question = Question.find(params[:id])
    question.destroy

    head :no_content
  end

  private

  def question_params
    params.permit(
      :title,
      :difficulty,
      :status,
      :topic_id
    )
  end
end