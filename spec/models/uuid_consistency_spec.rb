# spec/models/uuid_consistency_spec.rb
require 'rails_helper'

RSpec.describe "UUID環境の整合性チェック", type: :model do
  it "UUIDが文字列として生成され、関連付けが正しく動作すること" do
    # 1. Userの作成（IDがUUID形式の文字列であることを確認）
    # ユニークなメールアドレスを生成して作成
    user = User.create!(email: "test_#{SecureRandom.hex(4)}@example.com", password: "password")

    # IDが文字列(String)であり、UUIDの標準的な形式（36文字のハイフン区切り）に一致するか検証
    expect(user.id).to be_a(String)
    expect(user.id).to match(/\A[a-f0-9]{8}-[a-f0-9]{4}-4[a-f0-9]{3}-[89ab][a-f0-9]{3}-[a-f0-9]{12}\z/i)

    # 2. Profileの作成と紐付け
    # UserモデルとProfileモデルのUUIDによる1対多の関連を検証
    profile = user.profiles.create!(name: "Test User", label: "Work")
    expect(profile.user_id).to eq(user.id)

    # 3. ポリモーフィック関連の連鎖 (Note -> Work -> Activity)
    # Forestlyのコア機能である三層構造がUUIDで正しく繋がるか検証
    note = Note.create!(content: "UUID Test Note")
    work = Work.create!(actable: note)
    activity = Activity.create!(
      owner_profile: profile,
      actable: work,
      title: "Test Activity",
      status: :active,
      visibility_range: :is_private
    )

    # 外部キー（actable_idなど）がUUIDを正しく保持しているか検証
    expect(work.actable_id).to eq(note.id)
    expect(activity.actable_id).to eq(work.id)
    expect(activity.owner_profile_id).to eq(profile.id)

    # 4. 並び順の確認 (implicit_order_column の検証)
    # UUIDはランダムなため、作成順に並ばない。
    # モデルに設定した self.implicit_order_column = "created_at" が有効か確認。
    user2 = User.create!(email: "test2_#{SecureRandom.hex(4)}@example.com", password: "password")

    # 全件取得した際に、アルファベット順ではなく作成順（user -> user2）で並んでいるか
    expect(User.all.to_a).to eq([ user, user2 ])
  end
end
