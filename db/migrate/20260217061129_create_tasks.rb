class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks, id: :uuid, default: 'gen_random_uuid()' do |t|
      t.string :title
      t.text :description
      t.integer :status, default: 0, null: false, comment: '0=pending, 1=completed'
      t.references :user, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end
  end
end
