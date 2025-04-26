class LoginsController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authorize_request, except: :create

  def create
    @user = User.find_by_email(login_params[:email])
    if @user&.authenticate(login_params[:password])
      token = JsonWebToken.encode(user_id: @user.id)
      time = Time.now + 24.hours.to_i
      render json: { meta: { token: token, exp: time.strftime("%m-%d-%Y %H:%M"),
                      full_name: @user.full_name } }, status: :ok
    else
      render json: { error: 'unauthorized' }, status: :unauthorized
    end
  end

  private

  def login_params
    params.permit(:email, :password)
  end
end