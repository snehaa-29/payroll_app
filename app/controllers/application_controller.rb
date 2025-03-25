class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  helper_method :current_employee, :current_user, :logged_in?

  def current_employee
    @current_employee ||= Employee.find_by(id: session[:employee_id])
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_employee.present? || current_user&.admin?
  end

  def require_login
    unless logged_in?
      flash[:alert] = "Please log in to access this page."
      redirect_to login_path
    end
  end
end