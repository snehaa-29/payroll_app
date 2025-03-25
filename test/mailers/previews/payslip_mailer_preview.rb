class PayslipMailerPreview < ActionMailer::Preview
    def send_payslip
      employee = Employee.first
      payslip = Payslip.first
      PayslipMailer.send_payslip(employee, payslip)
    end
  end