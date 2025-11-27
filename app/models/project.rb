class Project < ApplicationRecord
  belongs_to :manager, class_name: "User"
  has_many :tasks, dependent: :destroy

  validates :name, presence: true
end
