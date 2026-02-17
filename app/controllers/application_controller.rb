class ApplicationController < ActionController::API
  before_action :authorize_request

  attr_reader :current_user

  private

  def authorize_request
    header = request.headers['Authorization']

    # If token missing
    unless header.present?
      render json: { error: "Authentication required" }, status: :unauthorized
      return
    end

    token = header.split(' ').last

    decoded = JsonWebToken.decode(token)

    unless decoded
      render json: { error: "Invalid token" }, status: :unauthorized
      return
    end

    @current_user = User.find_by(id: decoded[:user_id])

    unless @current_user
      render json: { error: "User not found" }, status: :unauthorized
    end
  end
end
