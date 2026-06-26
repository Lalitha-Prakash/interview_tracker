class UsersController < ApplicationController
  def create
    Rails.logger.info "Signup request received for email: #{params[:email]}"

    #binding.break

    user = User.new(user_params)

    if user.save
      Rails.logger.info "User created successfully with ID: #{user.id}"

      render json: user, status: :created
    else
      Rails.logger.error "User creation failed: #{user.errors.full_messages}"

      render json: user.errors, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.permit(:name, :email, :password)
  end
end