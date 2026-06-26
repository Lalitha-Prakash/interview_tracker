class CreateQuestions < ActiveRecord::Migration[8.1]
  def change
    create_table :questions do |t|
      t.string :title
      t.string :difficulty
      t.string :status
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end
  end
end
