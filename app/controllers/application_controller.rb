class ApplicationController < ActionController::Base
  before_action :set_current_user
  before_action :check_logged_in

  def set_current_user
    @current_user = User.find_by(id: session[:user_id])
  end

  def check_logged_in
    redirect_to root_path unless @current_user
  end
end
