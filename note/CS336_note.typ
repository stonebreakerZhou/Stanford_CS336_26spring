//全局配置 (放在最上面，只写一次)
#set page(
  paper: "us-letter",
  columns: 2,
  margin: (x: 1in, y: 1in), //缩减边距，让双栏更美观
  //设置页码的计数
  footer: context {
    let page_number = counter(page).at(here()).first()
    align(center, text(size: 9pt, font: "New Computer Modern")[
      #page_number
    ])
  },
)


//首页标题 (跨栏显示)
#place(top, scope: "parent", float: true)[
  #align(center)[
    #v(0.5in)
    #text(size: 25pt, weight: "bold")[Notes in LLM(Stanford-CS336-26spring)]
    #v(1em)
    #text(size: 14pt)[Sean] \
    #text(size: 10pt)[#link("stonebreaker365@163.com")]
    #v(1em)
    #block(width: 90%, stroke: (y: 0.5pt), inset: 1em)[
      #set align(left)
      *Abstract* --- This note records Sean's notes of Stanford University course CS336 taught in spring, 2026.
    ]
    #v(2em)
  ]
]













#pagebreak()





#place(top, scope: "parent", float: true)[
  #align(center + horizon)[  // horizon 让它垂直居中页顶区域，更美观
    #text(font: "Georgia", weight: "bold", size: 24pt)[§ Lec I]  //
    #v(0em)
    #line(length: 100%, stroke: 1pt)  // 可选：加一条装饰线
  ]
]

== Overview, Tokenization
\
=== 1. Overview
\
- The bitter lesson\

~~~~Wrong interpretation: scale is all that matters, algorithms don't matter.\

~~~~Right interpretation: #underline[algorithms that scale are what matter.]

#align(center)[
  #rect[
    $ "accuracy" = "efficiency" times "resources" $
  ]]
~~~~In fact, _efficiency is way more important at larger scales_ (can't afford to be wasteful).\
~~~~[Hernandez+ 2020] showed 44x algorithmic efficiency on ImageNet between 2012 and 2019.\

~~~~Framing: what is the best model one can build given a certain compute and data budget?\
~~~~In other words, _*maximize efficiency*_!
\
\
\

- LM landscape

#figure(
  image("lec1_LMlandscape.png", width: 100%),
)













#pagebreak()
