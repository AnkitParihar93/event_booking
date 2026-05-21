class AuthController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create_login, :create_signup]

  def create_login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id   
      redirect_to root_path
    else
      render :login
    end
  end

  def create_signup
    user = User.new(user_params)

    if user.save
      redirect_to events_path, notice: "Account created"
    else
      render :signup
    end
  end

  def logout
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out"
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end