# config/initializers/active_record_uuid.rb

# 1. SQLite使用時のみ、UUID型を文字列として扱うためのパッチ
# Render (PostgreSQL) ではこのブロックは無視されるのでエラーになりません
if defined?(ActiveRecord::ConnectionAdapters::SQLite3Adapter)
  ActiveRecord::ConnectionAdapters::SQLite3Adapter.class_eval do
    def native_database_types
      super.merge(uuid: { name: "varchar", limit: 36 })
    end
  end
end

# 2. Rails標準ライブラリのモデルにもUUID生成を適用する
# ActiveStorage (画像等) と ActionText (リッチテキスト) を対象にする
Rails.application.config.to_prepare do
  models = [
    ActionText::RichText,
    ActiveStorage::Blob,
    ActiveStorage::Attachment,
    ActiveStorage::VariantRecord
  ]

  models.each do |model|
    model.class_eval do
      # レコード作成前にIDが空ならUUIDをセットする
      before_create -> { self.id ||= SecureRandom.uuid }
    end
  end
end
