class ApplicationController < ActionController::API
before_action :authenticate_user!

  def is_admin?
    current_user.admin?
  end

  def is_manager?
    current_user.manager?
  end

  def is_employee?
    current_user.employee?
  end
end
