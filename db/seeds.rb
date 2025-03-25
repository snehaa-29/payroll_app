User.destroy_all
Employee.destroy_all

User.create!(
  name: "Sandhya Rani",
  email: "sandhya472rani@gmail.com",
  password: "password",
  password_confirmation: "password",
  role: "admin"
)

User.create!(
  name: "Shruti Behera",
  email: "snehashrutibehera@gmail.com",
  password: "password",
  password_confirmation: "password",
  role: "employee"
)

User.create!(
  name: "Sneha Sruti",
  email: "sneha99sruti@gmail.com",
  password: "password",
  password_confirmation: "password",
  role: "employee"
)

User.create!(
  name: "Surendra Kumar",
  email: "skbehera0691@gmail.com",
  password: "password",
  password_confirmation: "password",
  role: "employee"
)

Employee.create!(
  name: "Shruti Behera",
  address: "Big Street, Delhi",
  email: "snehashrutibehera@gmail.com",
  salary: 50000
)

Employee.create!(
  name: "Sneha Sruti",
  address: "Bank Colony, Mumbai",
  email: "sneha99sruti@gmail.com",
  salary: 60000
)

Employee.create!(
  name: "Surendra Kumarr",
  address: "Infocity Road, Mumbai",
  email: "skbehera0691@gmail.com",
  salary: 60000
)