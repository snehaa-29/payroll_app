class DashboardsController < ApplicationController
  before_action :require_login
  before_action :authorize_admin, only: [:admin]
  before_action :authorize_employee, only: [:employee, :employee_dashboard]

  def admin
    @total_employees = Employee.count
    @total_payslips = Payslip.count
    @employees_without_payslips = Employee.left_outer_joins(:payslips)
                                          .where(payslips: { id: nil })
                                          .count
    @recent_payslips = Payslip.order(created_at: :desc).limit(5) || []
  end

  def employee
    @employee = current_employee
  end

  def employee_dashboard
    @employee = current_employee
  end

  private

  def authorize_admin
    user = User.find_by(id: session[:user_id])
    unless user&.role == 'admin'
      redirect_to login_path, alert: "Access denied: Admins only."
    end
  end

  def authorize_employee
    unless current_employee
      redirect_to login_path, alert: "Access denied: Employees only."
    end
  end
end