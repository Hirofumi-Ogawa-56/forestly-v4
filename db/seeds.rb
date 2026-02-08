# db/seeds.rb
require "open-uri"

# --- 画像アタッチ用のヘルパーメソッド ---
def attach_avatar(record, url)
  begin
    file = URI.open(url)
    record.avatar.attach(io: file, filename: "avatar_#{SecureRandom.hex(4)}.png")
    puts "Successfully attached avatar for #{record.class}: #{record.try(:name) || record.try(:display_name)}"
  rescue => e
    puts "Failed to attach avatar: #{e.message}"
  end
end

puts "=== Seeding Started (UUID Mode) ==="

# --- 1. 土台（チームとルーム）の作成 ---
work_team = Team.find_or_create_by!(display_name: "株式会社Forestly")
school_team = Team.find_or_create_by!(display_name: "ABCクッキング")

# チャットルームの作成
room_all  = ChatRoom.find_or_create_by!(display_name: "全社連絡")
room_dev  = ChatRoom.find_or_create_by!(display_name: "開発部")
room_chat = ChatRoom.find_or_create_by!(display_name: "雑談")

[ "週末キャンプ会", "焚き火好き集まれ", "3月生クラス", "レシピ共有" ].each do |name|
  ChatRoom.find_or_create_by!(display_name: name)
end

# --- 2. 相手役（NPC）ユーザーの作成 ---
npc_user = User.find_or_create_by!(email: "npc_staff@example.com") do |u|
  u.password = "password123"
end

# --- 3. プロフィールの作成 ---
# 田中マネージャー
tanaka = npc_user.profiles.find_or_create_by!(profile_id: "tanaka_mgr") do |p|
  p.name = "田中 | Manager"
  p.label = "Work"
  p.team = work_team
  p.team_role = :admin
end
[ room_all, room_chat ].each { |r| tanaka.room_memberships.find_or_create_by!(chat_room: r) }

# 高橋さん
takahashi = npc_user.profiles.find_or_create_by!(profile_id: "takahashi_dev") do |p|
  p.name = "高橋 | Dev Leader"
  p.label = "Work"
  p.team = work_team
end
[ room_all, room_dev ].each { |r| takahashi.room_memberships.find_or_create_by!(chat_room: r) }

# 渡辺さん
watanabe = npc_user.profiles.find_or_create_by!(profile_id: "watanabe_des") do |p|
  p.name = "渡辺 | Designer"
  p.label = "Work"
  p.team = work_team
end
[ room_all, room_dev, room_chat ].each { |r| watanabe.room_memberships.find_or_create_by!(chat_room: r) }

# 小林先生
kobayashi = npc_user.profiles.find_or_create_by!(profile_id: "kobayashi_sensei") do |p|
  p.name = "小林先生 | ABC Cooking"
  p.label = "School"
  p.team = school_team
  p.team_role = :admin
end
if r_class = ChatRoom.find_by(display_name: "3月生クラス")
  kobayashi.room_memberships.find_or_create_by!(chat_room: r_class)
end

# --- 4. 初期コンテンツの作成 (修正版) ---
puts "Creating initial contents..."

begin
  # A. タイムライン投稿 (SocialPost)
  post1 = SocialPost.create!(content: "Forestly V4へようこそ！UUID化が完了しました。")
  Activity.create!(
    owner_profile: tanaka,
    actable: post1,
    title: "ウェルカムポスト", # タイトルあり
    status: :active,
    visibility_range: :is_public,
    permission_type: :read_only,
    allow_comment: true,
    allow_reaction: true
  )
  puts "Successfully created SocialPost Activity"

  # B. チャットメッセージ (RoomMessage)
  msg1 = RoomMessage.create!(content: "高橋さん、開発プロジェクトの進捗はどうですか？")
  Activity.create!(
    owner_profile: tanaka,
    actable: msg1,
    title: "チャットメッセージ", # 【重要】ここを追加しました
    chat_room_id: room_all.id,
    status: :active,
    visibility_range: :is_chat_room,
    permission_type: :read_only,
    allow_comment: true,
    allow_reaction: true
  )
  puts "Successfully created RoomMessage Activity"

  # C. 共有ドキュメント (Note -> Work -> Activity)
  note1 = Note.create!(content: "<h3>開発ガイドライン</h3><p>UUIDを主キーとして使用する際の注意点...</p>")
  work1 = Work.create!(actable: note1)
  Activity.create!(
    owner_profile: takahashi,
    actable: work1,
    title: "エンジニア向けUUID運用マニュアル", # タイトルあり
    status: :active,
    visibility_range: :is_team,
    team: work_team,
    permission_type: :edit_only,
    allow_comment: true,
    allow_reaction: true
  )
  puts "Successfully created Note Activity"

rescue ActiveRecord::RecordInvalid => e
  puts "❌ バリデーションエラーが発生しました:"
  puts "モデル: #{e.record.class}"
  puts "エラー内容: #{e.record.errors.full_messages.join(', ')}"
  raise e
end

puts "=== Seeding Completed Successfully! ==="
