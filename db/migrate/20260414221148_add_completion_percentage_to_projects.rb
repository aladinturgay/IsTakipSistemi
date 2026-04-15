class AddCompletionPercentageToProjects < ActiveRecord::Migration[8.1]
  def change
    add_column :projects, :completion_percentage, :integer, default: 0
  end
end
