class AddDeadlineToProjects < ActiveRecord::Migration[8.1]
  def change
    add_column :projects, :deadline, :datetime
  end
end
