class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project, only: [:create]

  # GET /tasks
  def index
    tasks = Task.includes(:project, :assignee)

    # Filtering
    tasks = tasks.where(status: params[:status]) if params[:status]
    tasks = tasks.where(assignee_id: params[:assignee_id]) if params[:assignee_id]
    tasks = tasks.where(project_id: params[:project_id]) if params[:project_id]

    tasks = tasks.page(params[:page]).per(10)

    render json: tasks.as_json(
      include: {
        assignee: { only: [:id, :name, :email] },
        project: { only: [:id, :name] }
      }
    )
  end

  # POST /tasks
  def create
    unless can_create_task?
      return render json: { error: "Access denied" }, status: :forbidden
    end

    task = @project.tasks.new(task_params)

    if task.save
      render json: task.as_json(
        include: {
          assignee: { only: [:id, :name, :email] },
          project: { only: [:id, :name] }
        }
      ), status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_project
    @project = Project.find(params[:project_id])
  end

  def can_create_task?
    current_user.admin? || (current_user.manager? && @project.manager_id == current_user.id)
  end

  def task_params
    params.require(:task).permit(:title, :status, :assignee_id, :due_date, :priority)
  end
end
