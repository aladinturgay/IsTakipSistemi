class Task < ApplicationRecord
  # Görev bir projeye aittir
  belongs_to :project

  after_commit :sync_project_completion_percentage, on: %i[create update destroy]

  private

  def sync_project_completion_percentage
    current_project = Project.find_by(id: project_id)
    return unless current_project

    current_project.update_column(:completion_percentage, current_project.completion_percentage)
  end
end