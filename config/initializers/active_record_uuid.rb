# config/initializers/active_record_uuid.rb

# Rails標準ライブラリのモデルにもUUID生成を適用する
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
