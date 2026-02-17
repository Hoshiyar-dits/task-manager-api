class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    # Enable pgcrypto extension for UUID generation
    enable_extension 'pgcrypto' unless extension_enabled?('pgcrypto')

    create_table :users, id: :uuid, default: 'gen_random_uuid()' do |t|
      t.string :name
      t.string :email
      t.string :password_digest
      t.integer :status, default: 1, null: false, comment: '0=inactive, 1=active'

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
