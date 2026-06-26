class TopicsController < ApplicationController
before_action :authenticate_user
  def index
    Rails.logger.info "Fetching all topics"

    topics = Topic.all

    Rails.logger.info "Found #{topics.count} topics"

    render json: topics
  end

  def show
    Rails.logger.info "Fetching topic with ID: #{params[:id]}"

    topic = Topic.find(params[:id])

    Rails.logger.info "Topic found: #{topic.name}"

    render json: topic
  end

  def create
    Rails.logger.info "Creating topic: #{params[:name]}"

    topic = Topic.new(topic_params)

    if topic.save
      Rails.logger.info "Topic created successfully with ID: #{topic.id}"

      render json: topic, status: :created
    else
      Rails.logger.error "Topic creation failed: #{topic.errors.full_messages}"

      render json: topic.errors,
             status: :unprocessable_entity
    end
  end

  def update
    topic = Topic.find(params[:id])

    Rails.logger.info "Updating topic ID: #{topic.id}"

    if topic.update(topic_params)
      Rails.logger.info "Topic updated successfully"

      render json: topic
    else
      Rails.logger.error "Topic update failed: #{topic.errors.full_messages}"

      render json: topic.errors,
             status: :unprocessable_entity
    end
  end

  def destroy
    topic = Topic.find(params[:id])

    Rails.logger.warn "Deleting topic ID: #{topic.id}"

    topic.destroy

    Rails.logger.warn "Topic deleted successfully"

    head :no_content
  end

  private

  def topic_params
    params.permit(:name, :user_id)
  end
end