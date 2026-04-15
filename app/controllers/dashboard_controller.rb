class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @projects = current_user.projects.includes(:tasks)
    @pending_tasks_count = current_user.projects.joins(:tasks).where(tasks: { completed: false }).count
    @all_tasks_count = current_user.projects.joins(:tasks).count
    @done_tasks_count = current_user.projects.joins(:tasks).where(tasks: { completed: true }).count
    @success_rate = @all_tasks_count.positive? ? ((@done_tasks_count.to_f / @all_tasks_count) * 100).round : 0

    @new_projects_count = @projects.count { |project| project.completion_percentage.zero? }
    @ongoing_projects_count = @projects.count { |project| project.completion_percentage.positive? && project.completion_percentage < 100 }
    @completed_projects_count = @projects.count { |project| project.completion_percentage == 100 }
  end
end
