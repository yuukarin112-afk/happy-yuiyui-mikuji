# 運勢（4種類）
%w[大吉 吉 中吉 小吉].each do |fortune_name|
  Fortune.find_or_create_by!(name: fortune_name)
end

# 小倉唯さんのおすすめ楽曲（アルバム『Bloomy』全12曲）
songs = [
  { title: "Wind of Bloom", youtube_music_url: "https://music.youtube.com/watch?v=3vsTWT7WEQg&si=Yz9NcmA873t0q_6a&drli=1" },
  { title: "花占いするの♡", youtube_music_url: "https://music.youtube.com/watch?v=e_lyzAv6k54&si=FZXcTItiInOqDstE&drli=1" },
  { title: "恋の秒針", youtube_music_url: "https://music.youtube.com/watch?v=W6EzHRWUS90&si=Cyp1nMzLbfxDnvRa&drli=1" },
  { title: "秘密♡Melody", youtube_music_url: "https://music.youtube.com/watch?v=tKFc_bkemdo&si=rbyohch1_QQGUD03&drli=1" },
  { title: "スターチス", youtube_music_url: "https://music.youtube.com/watch?v=Q8KD7sRBDFs&si=sr9gz8GfeVkI_CYE&drli=1" },
  { title: "Empty//Princess.", youtube_music_url: "https://music.youtube.com/watch?v=eVpFGyckOJU&si=-JXLbXTuYa4Y5BoB&drli=1" },
  { title: "君色のキセキ", youtube_music_url: "https://music.youtube.com/watch?v=5L2w287KVoM&si=b_iD3HlFvQ96JiPu&drli=1" },
  { title: "Lovely Happily Shiny Days", youtube_music_url: "https://music.youtube.com/watch?v=zVQyu_3HlK8&si=qFlcV1a_Cdgi5Mnq&drli=1" },
  { title: "One & Only", youtube_music_url: "https://music.youtube.com/watch?v=zVQyu_3HlK8&si=qFlcV1a_Cdgi5Mnq&drli=1" },
  { title: "センチメンタルメッセージ", youtube_music_url: "https://music.youtube.com/watch?v=ZloBOfVy3Uk&si=ITWYk7t11aIVsOCA&drli=1" },
  { title: "Love∞Vision", youtube_music_url: "https://music.youtube.com/watch?v=KWPWg6eGdGk&si=Lx-eLhiN7oHucjHU&drli=1" },
  { title: "わくわくシャンプー＆リンス", youtube_music_url: "https://music.youtube.com/watch?v=3PrsKSuEK2A&si=-LEl_sbaKLgwAehT&drli=1" }
]

songs.each do |song_attrs|
  song = Song.find_or_initialize_by(title: song_attrs[:title])
  song.youtube_music_url = song_attrs[:youtube_music_url]
  song.save!
end

# はっぴーおまじない（日常の小さな幸せに気づくメッセージ：30種類）
charms = [
  "朝いちばんに窓を開けて、深呼吸をひとつしてみよう✨",
  "お気に入りの飲み物をゆっくり味わう時間をつくろう☕",
  "今日あった「ちょっと嬉しいこと」を1つだけ思い出してみよう💖",
  "お気に入りの香りのハンドクリームやリップを塗って気分を上げよう🌷",
  "空を見上げて、雲の形や空の色を3秒だけ眺めてみよう☁️",
  "今日がんばった自分に「えらいね」と心の中で声をかけよう🎀",
  "背筋をすっと伸ばして、肩の力をふわっと抜いてみよう🌿",
  "お気に入りのマグカップやグラスで水分補給をしよう💧",
  "移動中や作業の合間に、1曲分だけ好きな音楽に浸ってみよう🎵",
  "今日着ている服や持ち物の「お気に入りポイント」を1つ見つけよう👗",
  "スマホを少しだけ置いて、目を閉じて10秒ゆっくり呼吸しよう🌙",
  "おいしいごはんやおやつを「おいしいなぁ」と味わって食べよう🍰",
  "鏡の前で口角をきゅっと上げて、にっこり笑ってみよう😊",
  "身の回りの小さなスペースを1か所だけサッと整えてみよう✨",
  "「ありがとう」をいつもより少しだけ丁寧な気持ちで伝えてみよう💌",
  "湯船につかるか、温かいシャワーで一日の疲れをじんわり流そう🛁",
  "今日出会えた小さな「かわいいもの」を心の中にコレクションしよう🍓",
  "焦りを感じたら、まずコップ1杯のお水や白湯をゆっくり飲もう🫖",
  "好きな色のペンや小物を目に入るところに置いてみよう🖊️",
  "寝る前に「今日も一日よく過ごせたな」と自分を労わろう🌟",
  "お気に入りの靴やバッグと一緒に、軽やかな一歩を踏み出そう👟",
  "季節の空気や風の心地よさを肌で感じてみよう🍃",
  "「できていること」を3つ数えて、自分の歩みを認めてあげよう🐾",
  "少しだけ早くベッドに入って、ふわふわのお布団を満喫しよう🛏️",
  "心ときめく言葉やフレーズを1つメモに残してみよう📖",
  "ストレッチで首や肩をゆっくり回して、体をほぐしてあげよう🧘‍♀️",
  "今日のラッキーカラーをピンクと決めて、身の回りから探してみよう💗",
  "誰かと比べるのをひと休みして、今日の自分のペースを大切にしよう🌸",
  "お風呂上がりや朝のスキンケアをいつもより丁寧に楽しもう🫧",
  "明日がちょっと楽しみになる小さな予定を1つだけ立ててみよう📅"
]

charms.each do |charm_body|
  Charm.find_or_create_by!(body: charm_body)
end
