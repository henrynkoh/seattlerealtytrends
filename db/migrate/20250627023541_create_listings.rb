class CreateListings < ActiveRecord::Migration[7.1]
  def change
    create_table :listings do |t|
      t.string :listing_id
      t.string :address
      t.integer :price
      t.integer :beds
      t.integer :baths
      t.string :neighborhood
      t.integer :days_on_market
      t.float :rental_yield
      t.float :roi
      t.float :cash_flow
      t.integer :bep_offer_price
      t.string :source_url

      t.timestamps
    end
    add_index :listings, :listing_id
  end
end
