class AuthController < ActionController::API
#   skip_before_action :authorize_request, only: [:register, :login]

  # Register
  # Creates a new user and returns an auth token. Uses exception handling
  def register
    begin
      user = User.create!(user_params)
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token: token, user: user }, status: :created
    rescue ActiveRecord::RecordInvalid => e
      render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
  end

  # Login
  def login
    begin
      user = User.find_by(email: params[:email])
      if user&.authenticate(params[:password])
        token = JsonWebToken.encode(user_id: user.id)
        render json: { token: token, user: { id: user.id, name: user.name, email: user.email } }, status: :ok
      else
        render json: { error: 'Invalid credentials' }, status: :unauthorized
      end
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
  end
  
  # Logout
  def logout
    begin   
        render json: { message: 'Logged out successfully' }, status: :ok
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
  end

  private

  def user_params
    params.permit(:name, :email, :password)
  end
end
