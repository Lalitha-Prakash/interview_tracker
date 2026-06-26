class ApplicationController < ActionController::Base
  skip_before_action :verify_authenticity_token

  def authenticate_user

    header = request.headers["Authorization"]

    token = header.split(" ").last if header

    decoded = JsonWebToken.decode(token)

    if decoded
      @current_user = User.find(decoded["user_id"])
    else
      render json: {
        error: "Unauthorized"
      }, status: :unauthorized
    end
  end
end