class ProjectsController < ApplicationController
  before_action :authenticate_user!
  # Burada :edit, :update, :destroy işlemleri için set_project lazım
  before_action :set_project, only: [:show, :edit, :update, :destroy]

  def index
    @projects = current_user.projects
  end

  def show
  end

  def new
    @project = current_user.projects.build
  end

  def edit
    # set_project sayesinde @project burada dolu gelir
  end

  def create
    @project = current_user.projects.build(project_params)
    if @project.save
      redirect_to @project, notice: "Proje başarıyla oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @project.update(project_params)
      redirect_to @project, notice: "Proje güncellendi."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy
    redirect_to projects_url, notice: "Proje silindi."
  end

  private

  def set_project
    @project = current_user.projects.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:title, :description, :deadline, :completion_percentage)
  end
end