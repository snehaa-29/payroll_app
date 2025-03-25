class MonthlyPayslipMailerJob
  include Sidekiq::Worker
  sidekiq_options queue: :default  

  def perform
    Employee.find_each do |employee|
      previous_month = (Date.today - 1.month).strftime("%B").downcase
      previous_year = (Date.today - 1.month).year
      
      payslips = employee.payslips.where("LOWER(month) = ? AND year = ?", previous_month, previous_year)

      puts "Processing: #{employee.name} | Payslips Found: #{payslips.count}"

      payslips.each do |payslip|
        puts "Attempting to send email to: #{employee.email} for Payslip ID: #{payslip.id}"
        begin
          PayslipMailer.send_payslip(employee, payslip).deliver_later
          puts "✅ Email enqueued for: #{employee.email}"
        rescue => e
          puts "❌ Failed to enqueue email for #{employee.email}: #{e.message}"
        end
      end
    end
  end
end