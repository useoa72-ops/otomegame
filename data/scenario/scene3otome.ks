scene3otome.ks
;---～けんじの説教耐久ゲームby正座～---


*kenji_sekkyo_minigame

[cm]
[bg storage="仮kyudojo.jpg" time="5000"]
[layopt layer="message0" visible=true]

*kennji_time_select
[cm]
いつけんじの説教が発生した？[l][r]
[link target="*weekend_morning_start"]1.休みの日の朝[endlink][r]
[link target="*bukatsu_tyu_start"]2.部活中[endlink][r]
[s]

*weekend_morning_start
[cm]
[eval exp="f.kennji_sekkyo_turnsuu=3"];けんじの説教ゲームターン数
*kennji_turn_check
[if exp="f.love_kennji <= -100"]
#
けんじの好感度が最悪になった！もう弓道部では生きていけないので強制退部だ！！[endlink][r][endif]
[GAMEOVER:短足４頭身の恐怖][p]
@s
[else]
#
けんじの説教はまだ終わりそうにない...!
@jump target="*weekend_morning_loop"
[endif]


#けんじ/*ここやり直し再検討*/
掃除がなっていない！[r]
落ち葉が１枚落ちていても気にしないということは[r]
早気・弛み・ぶすきも

#
*weekend_morning_loop
[cm]
[emb exp="f.turn"]さぁどうする？[r]

[link target="*weekend_morning_A"] A遅れてくる[endlink][r]
[link target="*weekend_morning_B"] B弓具庫で睡眠[endlink][r]
[link target="*weekend_morning_C"] C普通に入る[endlink][r]
[link target="*weekend_morning_D"] D態度に出す[endlink][r]

*weekend_morning_A


[eval exp="f.kennji_sekkyo_turnsuu -=1"]
@jump target="kenji_turn_check"


*fate_choice
[cm]
#/*仮*/
けんじがヒートアップしてきた！[p]
これは２時間コースかも...。[p]
けんじの自分語りのとき、まるお先輩はよく弓道場から消えるらしい。[p]
そういえば、「逃走」とかいうチートアイテムを持ってるって噂に聞いたような...[l][r]
[if exp="f.love_maruo >=60 && f.skil_tousou=false"]
#まるお
「俺とお前との仲だ。これを使え...ッッ!!」[p]
#
まるおからこっそり何かを手渡された[l][r]
**〈まるおの逃走アイテム〉**を手に入れた。[l][r]
[eval exp="f.skil_tousou ==true"]
〈まるおの逃走アイテム〉が解放された！[r]
けんじの説教から逃れることができる！[r]
[endif]

#
〈まるおの逃走アイテム〉本当に使う？[r]
[if exp="f.skil_tousou ==true"]
[link target="*use_skill_tousou"]
1.〈まるおの逃走アイテム〉を使う!まるおの好感度は４０上がり、[r]
まるおの必殺技〈どこでもスリーパー〉手に入れることができる。[r]
その代わり、けんじの好感度が４０下がる。[r]
[endlink][r][endif]
[link target="*use_stay_kennji"]
2.〈まるおの逃走アイテム〉は使わない！けんじの好感度を６０上げる！けんじ❤[r]
[endif]
[s]


*use_skill_tousou
[cm]
#
〈まるおの逃走アイテム〉を発動した！[p]
[eval exp="f.love_maruo +=40"]
[eval exp="f.love_kennji -=40"]
#まるお
「お前ってヤツは最高だ...!！わっちに弟子爆誕したぜ(#^_^#)[r]
けんじはオソマだから気に入られたらタバコ車に連れ込まれるから気をつけな。」[r]
*オソマは味噌を指すため悪口ではない。[r]
#
まるおとの絆が限界突破した。[r]
けんじ❤ルート 選ぶヤツいるわけ nothing *制作者 心の俳句[r]
まるおの必殺技 **〈どこでもスリーパー〉** を手に入れた。[l][r]

*kenji_sekkyo_minigame_end

*use_stay_kennji
[cm]
#
けんじの話に耐え続ける！本日もお勤めご苦労様です...[p]
[eval exp="f.love_kennji +=60"]
#けんじ
「よし、そろそろ練習はじめるぞー」
#
where is my 足の感覚？って感じだが、けんじからの信頼は爆上がりした！[p]

*kenji_sekkyo_minigame_end






/*逃走アイテム*/
