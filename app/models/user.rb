class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: JwtBlacklist


  has_many :managed_projects, class_name: 'Project', foreign_key: 'manager_id', dependent: :nullify
  has_many :assigned_tasks, class_name: 'Task', foreign_key: 'assignee_id', dependent: :nullify

  ROLES = %w[admin manager employee].freeze

  validates :name, presence: true
  validates :role, presence: true, inclusion: { in: ROLES }

  def admin?; role == 'admin' end
  def manager?; role == 'manager' end
  def employee?; role == 'employee' end
end
