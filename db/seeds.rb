# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
admin = User.create!(name: "Admin", email: "admin@test.com", password: "password", role: :admin)
manager = User.create!(name: "Manager", email: "manager@test.com", password: "password", role: :manager)
employee = User.create!(name: "Employee", email: "emp@test.com", password: "password", role: :employee)

project = Project.create!(name: "Project A", description: "Test", manager: manager)

Task.create!(
  title: "Task 1",
  status: "pending",
  project: project,
  assignee: employee
)
