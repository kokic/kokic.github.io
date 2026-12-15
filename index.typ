// typst compile --features html index.typ index.html
#set smartquote(enabled: false)
#import "html-compat.typ": a, div, em, header, html-or-body, li, p, span, ul

#let homepage(body) = html.html(lang: "en", dir: ltr)[
  #html.head[
    #html.meta(charset: "utf-8")
    #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
    #html.title[Kokic's Homepage]
    #include "import-katex.typ"
    #include "last-modified.typ"
    #html.link(rel: "stylesheet", href: "./main.css")
    #html.link(rel: "preconnect", href: "https://fonts.googleapis.com")
    #html.elem("link", attrs: (rel: "preconnect", href: "https://fonts.gstatic.com", crossorigin: ""))
    #html.link(
      rel: "stylesheet",
      href: "https://fonts.googleapis.com/css2?family=JetBrains+Mono:ital,wght@0,100..800;1,100..800&display=swap",
    )
    #html.link(rel: "stylesheet", href: "https://fonts.googleapis.com/css2?family=Manufacturing+Consent&display=swap")
  ]
  #html.body[#div(id: "content", body)]
]

#let ex(href, body) = a(href: href, target: "_blank", body)
#let no-print = div.with(class: "no-print")
#let cn = span.with(lang: "zh-Hans-CN")
#let hk = span.with(lang: "zh-Hant-HK")
#let ja = span.with(lang: "ja")
#let red = span.with(style: "color: #d53210")
#let term(title, body) = span(title: title, style: "text-decoration: underline;", body)
#let tex(raw) = raw.text

#let AGI = a(
  title: "Artificial General Intelligence",
  href: "https://en.wikipedia.org/wiki/Artificial_general_intelligence",
)[AGI]
#let MATP = term("Machine-Asisted Theorem Proving")[MATP]
#let LLM = term("Large Language Model")[LLM]

// Keep TeX delimiters in text nodes for the site's KaTeX auto-renderer.
#let katex = tex(`$\KaTeX$`)
#let infinity = tex(`$\infty$`)

#let segment(title, body) = div[
  #header(style: "font-size: 1.5em; font-variant-caps: small-caps; border-bottom: 1px solid silver;", title)
  #body
]

#let exhibit(title, hyphen: [—], subtitle, url: none, date: none, body) = div(style: "margin: 1em 0")[
  #div[#title #hyphen #em(subtitle)]
  #div(style: "margin-top: 0.25em; padding-left: 2em", body)
  #div(style: "text-align: right")[#date]
  #div(style: "text-align: right")[#ex("https://" + url)[#url]]
]

#show: html-or-body.with(homepage)

// DON'T LOSE YOUR WAY IN YOUR MIND
#header(
  {
    let item(href, body) = a(class: "item", href: href, body)
    span(style: "font-size: 1.5em; vertical-align: 0.4em", class: "manufacturing-consent-regular")[#red[K]okic Liu]
    span(style: "font-size: 1.5em", class: "jetbrains-mono-100")[/]
    span(style: "font-size: 0.8em; vertical-align: -0.2em", class: "jetbrains-mono-100")[\@kokic]
    span(id: "social")[
      in #item("mailto:kokicplus@gmail.com")[Email],
      #item("https://www.zhihu.com/people/kokic-86")[#cn[知乎]],
      #item("https://kokic.github.io/blog")[Blog],
      #item("https://mathstodon.xyz/@kokic")[Mastodon]
    ]
  },
  style: "font-size: 2em",
)

#segment[Profile][
  #p[
    My main research interests are Compiler Optimization, Document Language, Computer Algebra System, and Machine-Assisted Theorem Proving.
    I once worked as a visiting scholar at the #a(href: "https://bicmr.pku.edu.cn/", style: "color: var(--deep-red)", target: "_blank")[Beijing International Center for Mathematical Research at Peking University] for one year, during which I researched how to adjust the Lean 4 compiler to facilitate better generation of mathematical proofs by Large Language Models.
  ]
  #no-print[#p[
    I am also deeply interested in literary and artistic works with a strong personal style, such as the films of #hk[周星驰], the music composed by #ja[菅野よう子], #ja[梶浦由記], et #ja[神前暁], und the novels of #cn[鲁迅], #ja[芥川龍之介], and #ja[虚渊玄].
    Because the number one spot always remains an unknown, my second favorite anime of all time is #red[KILL la KILL], and my second favorite instrumental piece is the Kyogen track #ex("https://touhoudb.com/S/15963")[#ja[凋叶棕 — 狂言「九十九星降」]].
    I also do graphic design from time to time, creating logos for my own projects as well as those of my friends.
  ]]
]

#no-print[#segment[Belief][
  #ul[
    #li[
      #LLM;s cannot fundamentally evolve into #AGI, even if #LLM;s currently represent the closest approach humanity has achieved.
      Therefore, #MATP does not inherently imply using #LLM;s as the machine learning method for interactive theorem proving.
      Concurrently, the existence of Proof Assistants makes verifying the actual reliability of a proof highly feasible.
      For this reason, I also believe that #MATP will serve as a crucial testing ground on the path toward #AGI.
    ]
    #li[
      I conduct research, code, and ponder problems purely for pleasure — as a way of enjoying life.
      The questions I explore are not confined to mathematics and computer science. In fact, I see everything I do as a way of understanding and appreciating the beautiful facets of human intelligence.
    ]
    #li[Good design is the proper expression of functionality.]
  ]
]]

#segment[Selected Exhibits][
  // #no-print[#p[
  //   I have been a #ex("https://github.com/kokic")[GitHub user] for over 10 years.
  //   However, given GitHub's shameless introduction and promotion of LLM services for code review and #term("Pull Request")[PR], combined with major incidents affecting its core Git hosting functionality (such as lost commits), I will be moving all of my projects to #ex("https://codeberg.org/kokic")[Codeberg] and #ex("https://tangled.org/kokic.tngl.sh")[Tangled] in the future.
  // ]]

  // #exhibit(
  //   [Altsia #span(class: "no-print")[#span(style: "color: silver")[/a.lɛ.tʰ.ʃi.ja/]]],
  //   [An experimental markup language that respects document calculus.],
  //   url: "github.com/altsia/altsia", date: "February 8, 2026",
  // )[
  //   A structured markup language designed to overcome all known shortcomings of Markdown through proper design, with a strong focus on composability with related tools like #katex, Typst and #ex("https://github.com/kodama-community/kodama")[Kodama].
  // ]

  #exhibit(
    [The Full-Degree Conjecture for Hölder–Kantorovich Constants],
    hyphen: [],
    [],
    url: "doi.org/10.5281/zenodo.25228220",
    date: "December 15, 2026",
  )[
    Let #tex(`$C_p (r)$`) be the sharp constant in the Cassels form of the reverse Hölder inequality, where #tex(`$r>1$`) is the ratio of the endpoints. For integral #tex(`$p \ge 3$`) and rational #tex(`$r$`), we conjecture that #tex(`$C_p (r)$`) has degree #tex(`$p$`) over #tex(`$\mathbb Q$`).
  ]

  #exhibit(
    [Kodama],
    [A Typst-friendly static forest site generator.],
    url: "github.com/kodama-community/kodama",
    date: [January 19, 2025 - #infinity],
  )[
    Kodama is a Rust-based static site generator for evergreen notes. It compiles Markdown and Typst sources into interlinked HTML pages through a two-stage architecture, featuring automatic theming and graph-based organization inspired by #ex("https://www.jonmsterling.com/index/")[Jon Sterling]'s #ex("https://www.forester-notes.org/index/index.xml")[Forester].
  ]
]

#segment[Trivia][
  #exhibit(
    [Mooncraft],
    [A highly complete remake of Minecraft in MoonBit.],
    url: "github.com/kokic/mooncraft",
    date: [January 19, 2026 - #infinity],
  )[
    This zero-dependency game demo implements terrain generation, the infinite world, basic biomes, biome-dependent shaders, and complex entity models.
  ]

  #exhibit(
    [UniTeX],
    [Convert #tex(`$\TeX$`) into whatever you want.],
    url: "github.com/kokic/UniTeX",
    date: [February 10, 2024 - #infinity],
  )[
    This zero-dependency tool implements a #katex parser, which converts complex KaTeX macros into Unicode or Typst. Based on this core, it features a Web-based, real-time editor with built-in autocomplete for #katex macros.
  ]
]

#no-print[#div(style: "text-align: center; color: silver; margin: 2em 0", class: "manufacturing-consent-regular")[
  #"$$0 ~\\gt~ -\\int_S (\\text{Poincar$\\acute{\\text{e}}$ metric}) ~=~ 4\\pi(1-g)$$"
]]

#no-print[#span(style: "font-size: 0.8em; color: silver")[
  Page generated by #a(href: "https://typst.app/", style: "color: #239dad", target: "_blank")[Typst]. Last updated: #span(id: "last-updated")[].
]]
