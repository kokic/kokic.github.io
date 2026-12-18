// typst compile --features html list.typ list.html
#set smartquote(enabled: false)
#set page(paper: "iso-b5", margin: 18mm)
#import "html-compat.typ": div, html-or-body, span

#let tasting-list(body) = html.html(lang: "en", dir: ltr)[
  #html.head[
    #html.meta(charset: "utf-8")
    #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
    #html.title[Kokic's Homepage - Tasting List]
    #html.style(```css
      body { font-family: KaTeX_Main, serif; }
      @media screen {
        .paper { max-width: 760px; margin: 0 auto; padding: 28px; box-sizing: border-box; font-size: 20px; }
      }
      @media print {
        @page { size: 176mm 250mm; margin: 18mm; }
        .paper { font-size: 10.5pt; }
      }
    ```.text)
    #include "import-katex.typ"
  ]
  #html.body[#div(class: "paper", body)]
]

#let category(title) = div(
  style: "text-align: center; font-size: 1.5em; font-variant-caps: small-caps; border-bottom: 1px solid silver",
)[§ #title]
#let todo = html-or-body(_ => span(style: "display: inline-block; width: 1em")[], h(1em))
#let done = [☑]
#let date(body) = span(style: "color: silver")[#body.]
#let infinity = html-or-body(_ => `$\infty$`.text, [∞])

#show: html-or-body.with(tasting-list)

#category[Novel]

+ #done 补天
+ #done 奔月
+ #done 理水
+ #done 采薇
+ #done 铸剑
+ #done 出关
+ #done 非攻
+ #done 起死
+ #done Ein Landarzt
+ #done 美しさと哀しみと
+ #done 南京の基督
+ #done 煙草と悪魔
+ #done 戯作三昧
+ #done 蜘蛛の糸
+ #done 地獄変
+ #done 杜子春
+ #done 藪の中
+ #done 芋粥
+ #done 鼻

#category[Animation, Film]

+ #done 恶魔人 Crybaby
+ #todo BLACK LAGOON
+ #todo Paprika
+ #todo PERFECT BLUE
+ #done ダンタリアンの書架
+ #done 魔女と野獣
+ #todo FLCL
+ #todo Cowboy Bebop
+ #todo Samurai Champloo
+ #todo 四畳半神話大系
+ #todo 夜は短し歩けよ乙女
+ #todo 少女終末旅行
+ #done 傷物語Ⅲ冷血篇
+ #done 傷物語Ⅱ熱血篇
+ #done 傷物語Ⅰ鉄血篇
+ #done 鋼の錬金術師 嘆きの丘の聖なる星
+ #done 鋼の錬金術師 シャンバラを征く者
+ #done 鋼の錬金術師 FULLMETAL ALCHEMIST
+ #done 鋼の錬金術師
+ #todo 楽園追放 心のレゾナンス
+ #done 楽園追放 -Expelled From Paradise-
+ #todo 蟲師
+ #done KILL la KILL
+ #done 文豪ストレイドッグス DEAD APPLE
+ #done 文豪ストレイドッグス 第3シーズン
+ #done 文豪ストレイドッグス 第2シーズン
+ #done 文豪ストレイドッグス
+ #done とある魔術の禁書目録―エンデュミオンの奇蹟―
+ #done とある魔術の禁書目録Ⅲ
+ #done とある魔術の禁書目録Ⅱ
+ #done とある魔術の禁書目録Ⅰ
+ #done K SEVEN STORIES
+ #done K RETURN OF KINGS
+ #done K MISSING KINGS
+ #done K
+ #todo さよなら絶望先生
+ #done STEINS;GATE 0
+ #done STEINS;GATE 負荷領域のデジャヴ
+ #done STEINS;GATE 聡明叡智のコグニティブ・コンピューティング
+ #done STEINS;GATE
+ #todo 暦物語
+ #todo 化物語
+ #done 花物語
+ #done 続・終物語
+ #done 終物語
+ #done 偽物語
+ #done 傾物語
+ #done 鬼物語
+ #done 恋物語
+ #done 囮物语
+ #done 憑物語
+ #done 猫物語（白）
+ #done 猫物語（黒）

#category[Game]

+ #todo Ever 17.
+ #todo Danganronpa: Trigger Happy Havoc. #date[July 19, 2026 \~ ???]
+ #done Sheepy: A Short Adventure. #date[March 22, 2024 \~ June 23, 2026]
+ #done 魔法少女ノ魔女裁判. #date[December 18, 2025 \~ January 7, 2026]
+ #done 月影のシミュラクル -解放の羽-. #date[March 01, 2024]
+ #done Devil May Cry 5. #date[April 2, 2024 \~ #infinity]
+ #done Steins;Gate. #date[February 07, 2024 \~ May 14, 2024]
+ #done Witch Spring R. #date[December 23, 2023 \~ December 30, 2023]
+ #done Witch Spring I, II, and III. #date[2019]
