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

# --- 3. プロフィールの作成 (全員集合) ---

# --- Work (本業チーム) ---
tanaka = npc_user.profiles.find_or_create_by!(profile_id: "tanaka_mgr") do |p|
  p.name = "田中 | Manager"; p.label = "Work"; p.team = work_team; p.team_role = :admin
end
[ room_all, room_chat ].each { |r| tanaka.room_memberships.find_or_create_by!(chat_room: r) }

takahashi = npc_user.profiles.find_or_create_by!(profile_id: "takahashi_dev") do |p|
  p.name = "高橋 | Dev Leader"; p.label = "Work"; p.team = work_team
end
[ room_all, room_dev ].each { |r| takahashi.room_memberships.find_or_create_by!(chat_room: r) }

watanabe = npc_user.profiles.find_or_create_by!(profile_id: "watanabe_des") do |p|
  p.name = "渡辺 | Designer"; p.label = "Work"; p.team = work_team
end
[ room_all, room_dev, room_chat ].each { |r| watanabe.room_memberships.find_or_create_by!(chat_room: r) }

# --- Private (キャンプ仲間) ---
kenji = npc_user.profiles.find_or_create_by!(profile_id: "kenji_camp") do |p|
  p.name = "ケンジ"; p.label = "Private"
end
if r_camp = ChatRoom.find_by(display_name: "週末キャンプ会")
  kenji.room_memberships.find_or_create_by!(chat_room: r_camp)
end

yuka = npc_user.profiles.find_or_create_by!(profile_id: "yuka_cook") do |p|
  p.name = "ユカ"; p.label = "Private"
end

takuya = npc_user.profiles.find_or_create_by!(profile_id: "takuya_gear") do |p|
  p.name = "タクヤ"; p.label = "Private"
end

# --- School (料理教室) ---
kobayashi = npc_user.profiles.find_or_create_by!(profile_id: "kobayashi_sensei") do |p|
  p.name = "小林先生 | ABC Cooking"; p.label = "School"; p.team = school_team; p.team_role = :admin
end
if r_class = ChatRoom.find_by(display_name: "3月生クラス")
  kobayashi.room_memberships.find_or_create_by!(chat_room: r_class)
end

sasaki = npc_user.profiles.find_or_create_by!(profile_id: "sasaki_cook") do |p|
  p.name = "佐々木さん"; p.label = "School"; p.team = school_team
end

ito = npc_user.profiles.find_or_create_by!(profile_id: "ito_cook") do |p|
  p.name = "伊藤さん"; p.label = "School"; p.team = school_team
end

# --- 4. 初期コンテンツの作成 ---
puts "Creating initial contents..."

begin
  # 共通のウェルカムポスト
  post1 = SocialPost.create!(content: "Forestly V4へようこそ！UUID化が完了しました。")
  Activity.create!(
    owner_profile: tanaka, actable: post1, title: "ウェルカムポスト",
    status: :active, visibility_range: :is_public
  )
  puts "Successfully created SocialPost Activity"

rescue ActiveRecord::RecordInvalid => e
  puts "❌ バリデーションエラー: #{e.record.class} - #{e.record.errors.full_messages.join(', ')}"
  raise e
end

puts "=== Seeding Completed Successfully! ==="
