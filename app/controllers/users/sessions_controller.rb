class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  # Permit login params
  def sign_in_params
    params.require(:user).permit(:email, :password)
  end

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']
    render json: {
      message: "Login successful",
      token: token,
      user: resource.as_json(only: [:id, :name, :email, :role])
    }, status: :ok
  end

  def respond_to_on_destroy
    render json: { message: "Logged out" }, status: :ok
  end
end
