class TasksController < ApplicationController
  before_action :set_project

  def create
    @task = @project.tasks.build(task_params)
    if @task.save
      redirect_to @project, notice: "Görev eklendi."
    else
      redirect_to @project, alert: "Görev eklenemedi!"
    end
  end

  # YENİ EKLENEN KISIM BURASI:
  def toggle
    @task = @project.tasks.find(params[:id])
    # completed değerini tersine çevirir (true ise false, false ise true yapar)
    @task.update(completed: !@task.completed)
    redirect_to @project
  end

  def destroy
    @task = @project.tasks.find(params[:id])
    @task.destroy
    redirect_to @project, notice: "Görev silindi."
  end

  private

  def set_project
    @project = current_user.projects.find(params[:project_id])
  end

  def task_params
    params.require(:task).permit(:content)
  end
end