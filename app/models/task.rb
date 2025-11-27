class Task < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: "User"

  validates :title, presence: true
  validate :unique_title_within_project

  def unique_title_within_project
    if Task.where(project_id: project_id, title: title).exists?
      errors.add(:title, "must be unique within the project")
    end
  end
end
