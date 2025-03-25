class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[show edit update destroy]

  def index
    @employees = Employee.all
  end

  def dashboard
    @employee = Employee.find(session[:employee_id])
  end

  def show
  end

  def new
    @employee = Employee.new
  end

  def create
    @employee = Employee.new(employee_params)
  
    if @employee.save
      User.create!(
        name: @employee.name,
        email: @employee.email,
        password: "password",
        role: "employee"
      )
      redirect_to @employee, notice: "Employee was successfully created. Default password is 'Employee@123'. Advise them to change it."
    else
      render :new
    end
  end

  def edit
  end

  def update
    if params[:employee][:password].blank?
      params[:employee].delete(:password)
      params[:employee].delete(:password_confirmation)
    end
  
    if @employee.update(employee_params)
      redirect_to @employee, notice: 'Employee was successfully updated.'
    else
      render :edit
    end
  end

  def logout
    session[:employee_id] = nil
    redirect_to root_path, notice: "Logged out successfully."
  end

  def destroy
    @employee = Employee.find(params[:id])
    User.find_by(email: @employee.email)&.destroy  
    @employee.destroy
    redirect_to employees_path, notice: 'Employee and associated user account deleted successfully.'
  end

  def change_password
    @employee = Employee.find(session[:employee_id])
  end
  
  def update_password
    @employee = Employee.find(session[:employee_id])
    
    if @employee.user.authenticate(params[:current_password])
      if params[:new_password] == params[:password_confirmation]
        @employee.user.update(password: params[:new_password])
        redirect_to employee_dashboard_path, notice: "Password updated successfully."
      else
        flash.now[:alert] = "New passwords do not match."
        render :change_password
      end
    else
      flash.now[:alert] = "Current password is incorrect."
      render :change_password
    end
  end
  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(:name, :email, :address, :salary)
  end
end