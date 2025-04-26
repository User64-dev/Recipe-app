class CreateRecipes < ActiveRecord::Migration[8.0]
  def change
    create_table :recipes do |t|
      t.string :name
      t.text :ingredients
      t.string :made_by
      t.integer :time
      t.text :instruction

      t.timestamps
    end
  end
end
