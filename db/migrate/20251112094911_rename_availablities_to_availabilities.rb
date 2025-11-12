class RenameAvailablitiesToAvailabilities < ActiveRecord::Migration[8.1]
  def change
    rename_table :availablities, :availabilities
  end
end
