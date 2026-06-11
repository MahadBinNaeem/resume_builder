class CreateTemplates < ActiveRecord::Migration[8.1]
  def change
    create_table :templates do |t|
      t.string :name
      t.string :preview_image
      t.text :html_layout
      t.text :css_styles
      t.boolean :is_premium

      t.timestamps
    end
  end
end
