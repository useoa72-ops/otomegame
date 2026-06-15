scene2otome.ks
*kennji_anger_minigame

[cm]
[eval exp="f.kennji_iraira_turnsuu=3"];けんじのイライラゲームターン数
*kennji_turn_check
;もしけんじの好感度が-100以下になったら強制ゲームオーバー
[if exp="f.love_kennji <= -100"]
#
けんじの好感度が最悪になった！もう弓道部では生きていけないので強制退部だ！！[endlink][r][endif]
[GAMEOVER:短足４頭身の恐怖][p]
@s
[else]
#
けんじの説教はまだ終わりそうにない...!
@jump target="*kennji_anger_select"
[endif]




[cm]
[bg storage="仮kennji_face.jpg" time="5000"]
[layopt layer="message0" visible=true]/*合ってる？要確認*/
*kennji_anger_select
[cm]
#けんじ
「おい、[emb exp="f.player_name"]!!おまえ来い！！！💢」[p]

#
(うわ、けんじがブチ切れてる...どう切り抜ける!?)[p]

[link target="kennji_answer_A"]選択肢A:「チッ...はい」[endlink][r]
[link target="kennji_answer_B"]選択肢B:「顔がアカンわ」[endlink][r]
[link target="kennji_answer_C"]選択肢C:「無視」[endlink][r]
[link target="kennji_answer_D"]選択肢D:「ゴメンなさぁい❤只今❤」[endlink][r]

[if exp="f.help_komori==true"][link target="*use_komori"][お助けメンバー]こもりをけんじに差し出す。[endlink][r][endif]
[if exp="f.help_haru==true"][link target="*use_haru"][お助けメンバー]はるを呼ぶ[endlink][r][endif]
[if exp="f.help_reiya==true"][link target="*use_reiya"][お助けメンバー]れいやを犠牲にする。[endlink][r][endif]
[if exp="f.help_jyuna==true"][link target="*use_jyuna"][お助けメンバー]じゅなに見てもらうことにする。[endlink][r][endif]
[if exp="f.help_tihiro==true"][link target="*use_reiya"][お助けメンバー]れいやを犠牲にする。[endlink][r][endif]

*kennji_answer_A
[cm]
[eval exp="f.love_kennji -=40"]
#けんじ
「なんだその態度はァ！！！」[p]
[eval exp="f.kennji_iraira_turnsuu-=1"]/*1ターン消化*/
@jump target="kenji_turn_check"

*kennji_answer_B
[cm]
[eval exp="f.love_kennji -=100"]
#けんじ
「出ていけ」[p]
#
けんじの逆鱗に触れた！理不尽なハラスメントにより弓道部を退部せざるを得なくなった！[p]
**〈GAMEOVER:短足４頭身の恐怖〉**[l][r]
@s

*kennji_answer_C
[cm]
[eval exp="f.love_kennji -=80"]
#けんじ
「...」[p]
#
けんじをかんぜんに無視したため、けんじのイライラ度がMAXになった。[p]
[eval exp="f.kennji_iraira_turnsuu-=1"]
@jump target="kenji_turn_check"

*kennji_answer_D
[cm]
[eval exp="f.love_kennji -=10"]
#けんじ
「仕方ない、次から気をつけろ。」[p]
#
ダメージを最小限に抑えられたようだ！[p]
[eval exp="f.kennji_iraira_turnsuu-=1"]
@jump target="kenji_turn_check"

;---お助けメンバーを召喚する場合---
*use_komori
[cm]
#
私はカバンの中からこもり先輩を取り出してけんじに差し出した。[p]
#けんじ
「今日もこもりは元気だなぁ」[p]
#
けんじの態度が急激に柔らかくなった！[p]
[eval exp="f.kennji_iraira_turnsuu-=2"];ターンが２つも少なくなった！[p]
[eval exp="f.help_komori=false"];お助けメンバーこもりを使い切った。[p]
@jump target="kennji_turn_check"

*use_haru
[cm]
#
私は近くにいたはる先輩を呼び出した。[p]
#けんじ
「おい、はる😄最近どうだ？なんか困ったことあるか？」[p]
#
けんじはご機嫌になり説教どころではなくなった！[p]
[eval exp="f.kennji_iraira_turnsuu-=1"];ターンが１つ少なくなった！[p]
[eval exp="f.love_kennji +=60"];けんじの好感度が60も上がった!
[eval exp="f.help_haru=false"];お助けメンバーはるを使い切った。[p]

@jump target="kennji_turn_check"

*use_reiya
[cm]
#
私は隠れてスマホをいじっていたれいや先輩を犠牲にした。[p]
#けんじ
「おい小野ォォォォォ！！💢💢💢💢！！！」
#
あぶない！けんじの怒りに火がついてしまった！！[p]
[eval exp="f.kennji_iraira_turnsuu+=2"];ターン数が逆に２つも増えた！？[p]
[eval exp="f.love_kennji -=40"];けんじの好感度が40下がった?![p]
[eval exp="f.help_haru=false"];お助けメンバー（？）れいやを使い切った。[p]

*use_jyuna
[cm]
#
私はじゅな先輩に練習をみてもらうことにした。[p]
#けんじ
「おお、じゅな。馬手を中心にみてやれ。」[p]
[eval exp="f.kennji_iraira_turnsuu-=1"];ターンが１つ少なくなった！[p]
[eval exp="f.love_kennji +=20"];けんじの好感度が20上がった!

*kennji_anger_minigame_end


