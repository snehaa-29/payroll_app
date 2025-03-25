class SessionsController < ApplicationController
  skip_forgery_protection only: :destroy

  def new
  end

  def create
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      if user.admin?
        session[:user_id] = user.id
        session.delete(:employee_id)
        redirect_to admin_dashboard_path, notice: "Welcome Admin!"
      elsif user.employee?
        employee = Employee.find_by(email: user.email)
        if employee
          session[:employee_id] = employee.id
          session.delete(:user_id)
          redirect_to employee_dashboard_path, notice: "Welcome Employee!"
        else
          flash.now[:alert] = "Employee record not found. Contact admin."
          render :new
        end
      else
        flash.now[:alert] = "Invalid role."
        render :new
      end
    else
      flash.now[:alert] = "Invalid email or password."
      render :new
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out successfully."
  end
end