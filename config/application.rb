# config/application.rb
require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module ForestlyV4
  class Application < Rails::Application
    config.load_defaults 7.2

    config.autoload_lib(ignore: %w[assets tasks])

    config.time_zone = "Tokyo"
    config.active_record.default_timezone = :local
    config.i18n.default_locale = :ja

    # --- 最終修正版：SQLiteでUUID型を文字列としてダンプ可能にする設定 ---
    initializer "sqlite3.register_uuid", after: "active_record.initialize_database" do
      ActiveSupport.on_load(:active_record) do
        ActiveRecord::ConnectionAdapters::SQLite3Adapter.class_eval do
          # SQLiteのアダプタが型を判定する際の挙動を強制的に拡張します
          def type_map
            @type_map ||= super.tap do |mapping|
              # UUIDを型名として認識し、String型として扱うようマッピング
              mapping.register_type "uuid", ActiveRecord::Type::String.new
              mapping.register_type "UUID", ActiveRecord::Type::String.new
              # 空の型名が来た場合も、IDカラムであればStringとして扱う（エラー対策）
              mapping.register_type "", ActiveRecord::Type::String.new
            end
          end

          # スキーマを書き出す（ダンプ）際に、UUIDを無視させないための設定
          def extract_type(sql_type)
            case sql_type
            when /uuid/i then :uuid
            else super
            end
          end
        end
      end
    end
  end
end
