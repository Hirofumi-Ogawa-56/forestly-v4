# app/models/application_record.rb
class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # レコードがDBに保存される前に実行する処理
  before_create :set_uuid

  private

  def set_uuid
    # IDが空（UUID環境で新規作成時）の場合、UUIDを生成してセットする
    self.id = SecureRandom.uuid if self.id.blank?
  end
end
