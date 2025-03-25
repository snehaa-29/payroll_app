class PayslipsController < ApplicationController
  before_action :set_payslip, only: %i[show edit update destroy]

  def index
    if current_user&.admin?
      @payslips = Payslip.all
    elsif current_employee
      @payslips = current_employee.payslips
    else
      redirect_to root_path, alert: "Unauthorized access!"
    end
  end

  def show
    if params[:employee_id]
      @employee = Employee.find(params[:employee_id])
      @payslip = @employee.payslips.find(params[:id]) 
    else
      @payslip = Payslip.find(params[:id])
      @employee = @payslip.employee 
    end
  
    if @payslip.nil?
      flash[:alert] = "Payslip not found for this employee."
      redirect_to employees_path
    else
      respond_to do |format|
        format.html
        format.pdf do
          render pdf: "Payslip_#{@employee.name}", 
                 template: 'payslips/show', 
                 layout: 'pdf'
        end
      end
    end
  end

  def new
    @payslip = Payslip.new
  end

  def create
    @payslip = Payslip.new(payslip_params)
    if @payslip.save
      PayslipMailer.send_payslip(@payslip.employee, @payslip).deliver_now
      flash[:notice] = "Payslip created and emailed successfully."
      redirect_to @payslip
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @payslip.update(payslip_params)
      redirect_to @payslip, notice: 'Payslip was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @payslip.destroy
    redirect_to payslips_url, notice: 'Payslip was successfully deleted.'
  end

  def download_pdf
    @payslip = Payslip.find(params[:id])   
    @employee = @payslip.employee          
  
    respond_to do |format|
      format.pdf do
        render pdf: "Payslip_#{@employee.name}",
               template: 'payslips/show',
               layout: 'pdf'
      end
    end
  end
  private

  def payslip_params
    params.require(:payslip).permit(:employee_id, :month, :year, :amount, :pay_date)
  end

  def set_payslip
    @payslip = Payslip.find(params[:id])
  end


end