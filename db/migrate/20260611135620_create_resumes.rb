class CreateResumes < ActiveRecord::Migration[8.1]
  def change
    create_table :resumes do |t|
      t.references :user, null: false, foreign_key: true
      t.string :full_name
      t.string :email
      t.string :phone
      t.text :summary
      t.jsonb :experience
      t.jsonb :education
      t.jsonb :skills
      t.integer :template_id

      t.timestamps
    end
  end
end
