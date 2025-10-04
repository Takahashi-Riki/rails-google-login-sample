class SessionsController < ApplicationController
  skip_before_action :check_logged_in, only: :create

  def create
    auth_hash = request.env['omniauth.auth']
    user = User.find_or_create_by(email: auth_hash.info.email) do |user|
      user.name = auth_hash.info.name
    end
    log_in(user) if user
    redirect_to root_path
  end
   
  def destroy
    log_out
    redirect_to root_path
  end

  private
  
  # @param [User] user
  # @return [void]
  def log_in(user)
    session[:user_id] = user.id
    @current_user = user
  end

  # @return [void]
  def log_out
    session.delete(:user_id)
    @current_user = nil
  end
end
