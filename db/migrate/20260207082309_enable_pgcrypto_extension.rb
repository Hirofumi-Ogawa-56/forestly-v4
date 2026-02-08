 # db/migrate/xxxx_enable_pgcrypto_extension.rb
 class EnablePgcryptoExtension < ActiveRecord::Migration[7.2]
  def change
    enable_extension 'pgcrypto'
  end
 end
