class ProjectsController < ApplicationController
  before_action :authenticate_user!

  # GET /projects
  def index
    projects =
      if current_user.admin?
        Project.all
      elsif current_user.manager?
        Project.where(manager_id: current_user.id)
      else
        Project.joins(:tasks).where(tasks: { assignee_id: current_user.id }).distinct
      end

    projects = projects.includes(:manager, tasks: :assignee).page(params[:page]).per(10)

    render json: projects.as_json(
      include: {
        manager: { only: [:id, :name, :email] },
        tasks: {
          include: { assignee: { only: [:id, :name, :email] } },
          except: [:project_id]
        }
      },
      except: [:manager_id]
    )
  end
end
