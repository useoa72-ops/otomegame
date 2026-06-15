;--------------------------------------------
;岡山朝日弓道部恋愛ゲーム-scene1
;--------------------------------------------

;---変数初期設定---
[eval exp="f.love_nishico=0"]
[eval exp="f.love_maruo=0"]
[eval exp="f.love_shinntyann=0"]
[eval exp="f.love_terasawa=0"]
[eval exp="f.love_nakai=0"]
[eval exp="f.love_nagisa=0"]
[eval exp="f.love_kennji=0"]
[eval exp="f.love_yamashita=0"]
[eval exp="f.love_ono=0"]
[eval exp="f.love_tikamoto=0"]
[eval exp="f.love_aikawa=0"]
[eval exp="f.love_hime=0"]
[eval exp="f.love_konndou=0"]
[eval exp="f.love_eguchi=0"]


[eval exp="f.player_question=0"]
[eval exp="f.player_skirt_length=0"]
[eval exp="f.player_shimoneta_defence=3"]


;---習得スキル---
[eval exp="f.skil_tousou=false"]
[eval exp="f.skil_M_talk=false"]
[eval exp="f.skil_magao=false"]
[eval exp="f.skil_aisowarai=false"]
[eval exp="f.player_attack=10"]
[eval exp="f.player_target_accuracy=0"]

;---所持アイテム---
[eval exp="f.item_print=false"]
[eval exp="f.item_bell=false"]
[eval exp="f.item_dougu=false"]

;---お助けメンバー---/*最初はもってないのでfalse持ったらtrue*/
[eval exp="f.help_komori=false"]
[eval exp="f.help_haru=false"]
[eval exp="f.help_reiya=false"]
[eval exp="f.help_jyuna=false"]
[eval exp="f.help_tihiro=false"]


*start
[cm]
[bg storage="仮kyudo.jpg" time="5000"]
[layopt layer="message0" visible=true]

#[emb exp="f.player_name"]
「はぁ...！初日から遅刻するなんて、私やらかしちゃった...！」[p]

#
私は息を切らせながら、岡山朝日高校の弓道場へと駆け込んだ。[p]
そこには、すでに独特なオーラを放つ先輩たちが集まっていた。[p]

＃にしこ
「あ、新入部員？ウホッ🦍...ゴホン、よく来たわね」[p]

＃早速、強烈な洗礼を受けた気がする。[p]
この部活で生き残り、恋を掴み取るには、最初の立ち回りが重要になりそうだ...。[p]

; ----属性選択の分岐----
#
(まずは、自分の「属性」を設定しなくては...!)
[link target="*select_kyonyu"] [1]
[link target="*select_bijin"]  [2]
[link target="*select_lori"]   [3]
[s]

; ----各属性の分岐先----
*select_kyonyu
[cm]
#
(よし、巨乳属性で勝負しよう。イベントでの男子の視線が変わるはず...!)[p]
[eval exp="f.player_type = 'kyonyu'"]
@jump target="*next_phase"

*select_bijin
[cm]
#
(よし、美人属性で行こう。高嶺の花として先輩たちを魅了するのよ！)[p]
[eval exp="f.player_type = 'select_bijin'"]
@jump target="*next_phase"

*select_lori
[cm]
#
(よし、ロリ属性ね。先輩たちに可愛がってもらう作戦ね！)[p]
[eval exp="f.player_type = 'select_lori'"]
@jump target="*next_phase"

; ----次の共通イベント----
*next_phase
[cm]
#にしこ
「じゃあ、まずは誰に話を詳しく聞きたい？私にする？それとも...」[p]

; ここから中井先輩の仲介や、各ルートへの選択肢へ繋がります
[link target="*route_nishiko"] にしこ先輩に聞く [endlink][r]
[link target="*route_nakai"] 中井先輩に聞く （味噌汁の具材チェック）[endlink][r]
[s]

*route_nishiko
[cm]
#にしこ
「あら、私を選ぶなんていいセンスしてるじゃない。アニオタ話、する？」[p]
@jump target="*game_over_check"

*route_nakai
[cm]
#中井
「ふむ...君は『お椀』タイプかな？それとも『なめこ』かな？」[p]
@jump target="*game_over_check"

*game_over_check
[cm]
#
(...ガサゴソ。背後のタバコの森から物音がする...!)
#
あぶない!将来上洛しそうな野生の猿が現れた！[p]
[link target="*saru_end"] 猿と手をつなぐ[endlink][r]
[link target="*saru_avoid"]全力で回避する[endlink][r]
[s]

*saru_end
[cm]
#野生の猿
「ウキィーーー！！(がしっ)」[p]
#
私は猿に答えて手をつないでしまった！[p]
そのまま猿のすみかへと連れ去られた...。[p]
[bg storage="仮black.jpg" time="3000"]
そのまま猿のすみかへと連れ去られた...。[p]
[BADEND:野生への帰化] [p]
@s

*saru_avoid
[cm]
#
私は間一髪で猿の誘惑を振り切った！危なかった...
ゲームはここから本格的にスタートする！[p]
〈続く〉[p]

;---ここから書き換え---

@jump storage="scene2otome.ks" target="scene2otome"


