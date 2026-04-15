class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :content
      t.references :project, null: false, foreign_key: true
      t.boolean :completed

      t.timestamps
    end
  end
end
