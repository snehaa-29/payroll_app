class PayslipMailer < ApplicationMailer
  default from: ENV['EMAIL_USERNAME']

  def send_payslip(employee, payslip)
    @employee = employee
    @payslip = payslip

    attachments["payslip_#{payslip.id}.pdf"] = WickedPdf.new.pdf_from_string(
      render_to_string(
        template: 'payslips/pdf',
        layout: 'pdf',
        formats: [:html]
      )
    )

    mail(to: @employee.email, subject: 'Your Payslip')
  end

  def send_monthly_payslips
    MonthlyPayslipMailerJob.perform_later
  end
  
end