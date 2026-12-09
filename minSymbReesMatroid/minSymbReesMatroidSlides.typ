#import "@preview/touying:0.7.4": *
#import themes.university: *
// #import "@preview/diatypst:0.9.3": *
#import "@preview/dashy-todo:0.1.3": todo
// #import "@preview/diagraph:0.3.7": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/curryst:0.5.1" as curryst: rule
#import "@preview/showybox:2.0.4" as mod-showybox
#import "@preview/adaptive-dots:0.1.0": adaptive-dots
#import "@preview/xarrow:0.4.0": xarrow
#import emoji: shark
#import emoji: camel 
#import emoji: checkmark 

#show: adaptive-dots

//#let mypause = pause
#let mypause = []

// #import "@preview/theoretic:0.4.0"
// #import theoretic.presets.basic: * // this will automatically load predefined styled environments
// #show ref: theoretic.show-ref      // this is necessary for references to theorems to work

#let razRed = rgb("9d2235")
#let primary-color = razRed
#let secondary-color = rgb("ffe4e1").darken(40%)
#let text-color = black

#let circ1col = rgb("df6e10")
#let circ2col = rgb("0072b2")
#let circ3col = rgb("b09432")
#let circ4col = rgb("bc6997")

#let colbf(c,x) = text(fill: c, $#x$)

#let ul = math.underline

#set cite(form: "normal", style:"annual-reviews-author-date")
#show cite: it => {
  show regex("Crosby"): "-"
  it
}

#let showybox-frame-style = (
  title-color: secondary-color.lighten(25%),
  body-color: secondary-color.transparentize(80%),
  border-color: color.luma(100%, 0%),
)
#let showybox = mod-showybox.showybox.with(
  frame: showybox-frame-style,
  body-style: (
    color: text-color,
  ),
)
#let titledBox(title, content) = { 
  showybox(
    frame: showybox-frame-style + (border-color: primary-color),
    title-style: (
      boxed-style: (
        anchor: (y: horizon, x: center),
      )
    ),
    title: title,
    {
      content
    }
  )
}
#let definition(of-thing, content) = { 
  showybox(
    frame: showybox-frame-style + (border-color: primary-color),
    title-style: (
      boxed-style: (
        anchor: (y: horizon, x: center),
      )
    ),
    title: of-thing.replace(regex("^\w"), m=>upper(m.text)),
    {
      show of-thing: v => underline[*#v*]
      content
    }
  )
}
#let theorem(of-thing, content) = { 
  showybox(
    frame: showybox-frame-style + (border-color: primary-color),
    title-style: (
      boxed-style: (
        anchor: (y: horizon, x: center),
      )
    ),
    title: "Theorem: " + of-thing.replace(regex("^\w"), m=>upper(m.text)),
    {
      show of-thing: v => underline[*#v*]
      content
    }
  )
}
#let notation(content) = { 
  showybox(
    frame: showybox-frame-style + (border-color: primary-color),
    title-style: (
      boxed-style: (
        anchor: (y: horizon, x: center),
      )
    ),
    title: "Notation",
    {
      content
    }
  )
}

#show: university-theme.with(
  aspect-ratio: "16-9",
  config-colors(
    primary: primary-color,
    secondary: secondary-color,
    neutral-lightest: rgb("#ffffff"),
    neutral-darkest: rgb("#000000"),
  ),
  config-info(
  title: [How to meet every spanning tree $ell$ times and the symbolic Rees algebra of matroidal ideals],
   // Minimal Algebra Generators of Symbolic Rees Algebras of Matroidal Ideals",
  // subtitle: "easy slides in typst",
  date: "10.06.2026",
  authors: ([#v(-9pt)David Crosby \ Advisor: Dr. Paolo Mantero]),
  //institution: ([Master online slides of Presented at: University of Nebraska - Lincoln \ Discrete Mathematics Seminar]),
  // footer-title: "Advisor: Dr. Paolo Mantero",
  // logo: image("./UA_Logo.png")
  )
)


#title-slide()

= Contribution 
== Setup
#v(-10pt)
#theorem("Rees Algebra Generating Set")[
  $cal(R)_s (I_cal(M))=R["SFP"_i (I_cal(M)): 0 <= i <= "height"(I_cal(M))]$ where \ $"SFP"_i (I)= (g in G(I^((i))): g "is square free")$.
  - #cite(<Mantero2026>)#cite(<DiPasquale2024>)
]
#mypause
#v(-18pt)
Notation:
- $I_cal(M)$: Stanley-Reisner ideal of independence complex of matroid, $cal(M)$.#mypause
- $"MAG"_ell (I):= {g in G("SFP"_ell (I)) : g t^ell "is a Minimal Algebra Generator of " cal(R)_s (I))}$ 
- $"nMAG"_ell (I):= G("SFP"_ell (I)) without "MAG"_ell (I)$#mypause
- We give a combinatorial object, *RG-sequences*, that lets us describe $G("SFP"_ell (I_cal(M)))$.

== Some results #cite(<crosby26>)
#grid(rows:(auto),columns:(auto,auto), gutter:10pt,
[
#theorem("MAG Checking")[ #set text(size:23pt)
#v(-10pt)
For $m in G("SFP"_ell (I_cal(M)))$,

  $m=m_1m_2 in "nMAG"_ell (I_cal(M))$ 

  $<==>$ for some (all) RG-Seq, $#ul[c]$, with $lcm(#ul[c])=m$, has $#ul[c]=#ul[a] union.sq #ul[b]$ and $lcm(#ul[a])=m_1,lcm(#ul[b])=m_2$

  $<==> cal(M)|_m=cal(M)|_(lcm(#ul[a])) plus.o cal(M)|_lcm(#ul[b])$
]#v(-10pt)#mypause
], [
#theorem("Refined Tower Structure")[#set text(size:22pt)
  $m in G(I^((ell))_cal(M))$ 
  $<==>$ 
  $m =& lcm(ul(d_s))\ &lcm(ul(d_s),ul(d_(s-1)))\ &  dots.v \ & lcm(ul(d_s),ul(d_(s-1)), dots, ul(d_1))$ 

  where each $ul(d_i)$  and $ul(d)=(ul(d_s), dots, ul(d_1))$ is an RG-sequence and $sum_(k=1)^s k|ul(d_k)|=ell$.
]
])
#pagebreak()
#v(-10pt)
#grid(rows:(auto),columns:(auto,auto),
[#theorem("Multiplicative Betti Number Splitting")[
  If $m=m_1m_2 in "nMAG"_ell (I_cal(M)) inter G(I^((ell_1))I^((ell_2)))$ then $beta_(ell,m)(R slash I_cal(M)) = beta_(ell_1,m_1)(R slash I_cal(M))beta_(ell_2,m_2)(R slash I_cal(M))$
]
#mypause
],[
#theorem("G(SFP(I)) Minimal then Complete Intersection")[
  Set $c="height"(I_cal(M))$, then for $ell<c$, $|G("SFP"_ell (I_cal(M))|=binom(c,ell)$ iff $I_cal(M)$ is complete intersection.
]
#mypause
])
#v(-25pt)
#theorem("flats are intersections of hyperplanes improved")[
  Any flat $F$  is the intersection of hyperplanes, $H_1, dots, H_("corank"(F))$ with any intersection of $k$ many $H_i$ being a flat of corank $k$.
]
#mypause


//== About Me
//
//#columns(2)[
//- Fayetteville native
// - Undergrad at UARK
// - Masters at Missouri State University
// - PhD at UARK
//#mypause
//- Roller skater 🛼
//  - trails, rink, and derby
//- Make my own yogurt
//- Love travelling
//- Learning how to juggle
//#colbreak()
//#block(breakable: false)[
//#v(-45pt)
//#grid(columns:(auto, auto), rows: (auto,auto), align: center,
//  grid.cell(
//    rowspan: 2,
//    meanwhile+scale(100%,box(image("meSkatingAndJuggline.png")))
//  ),
//  "",
//  // scale(100%,box(image("wine.jpg"))),
//  scale(100%,box(image("mexicoMe.jpg")))
//)]]
//
//== About my math
//
//#columns(2)[
//I study symbolic powers of matroidal ideals. 
//  - Furthered a way to describe □-free $m in G(I_cal(M)^((ell)))$ in terms of unions of circuits such that all sub-unions are generators
//  #mypause
//  // In particular the symbolic Rees algebra of Stanley-Reisner rings associated to matroids.
//    // - #text(size:10pt)[ $cal(R)_s (I_cal(M)) = R[m t^ell: m in G("SFP"_ell (I_cal(M))), cal(M)|_m "is connected" , ell >= 0]$ ]
//  - An application is finding edges that intersect every spanning tree so many times.
//  #mypause
//  - Interested in applying this framework to other problems in matroid theory
//
//#colbreak()
//#meanwhile
//#v(-140pt)
//#block(breakable: false)[
//  #grid(columns:(auto, auto), rows: (auto,auto), align: center,
//  scale(45%, diagram({
//	node((-1, -1), [$🏙$])
//	node((-1, 1), [$🏙$])
//	node((1, 1), [$🏙$])
//	node((1, -1), [$🏙$])
//	node((3, 3), [$🏙$])
//	edge((3, 3), (1, 1))
//	edge((1, 1), (1, -1))
//	edge((-1, 1), (1, 1), [$🦈🐫$], label-side: center)
//	edge((-1, 1), (-1, -1), [$🦈🐫$], label-side: center)
//	edge((-1, -1), (1, -1), [$🦈🐫$], label-side: center)
//	edge((-1, 1), (3, 3), [$🐫$], label-side: center)
//	edge((1, -1), (3, 3), [$🦈$], label-side: center)
//	edge((-1, 1), (1, -1))
//})),
// scale(45%)[ #align(center, diagram({
// 	node((-1, -2), [$bullet$])
// 	node((-1, 1), [$bullet$])
// 	node((1, 1), [$bullet$])
// 	node((1, -2), [$bullet$])
// 	node((3, 4), [$bullet$])
// 	node((0, -1), [$bullet$])
// 	node((0, 0), [$bullet$])
// 	node((2, 2), [$bullet$])
// 	node((1, 2), [$bullet$])
// 	node((-2, -1), [$star$])
// 	node((0, -3), [$star$])
// 	node((3, 1), [$star$])
// 	node((0, 3), [$star$])
// 	edge((3, 4), (1, 1), [$g$], label-side: center)
// 	edge((1, 1), (1, -2), [$e$], label-side: center)
// 	edge((-1, 1), (1, 1), [$d$], label-side: center)
// 	edge((-1, 1), (-1, -2), [$a$], label-side: center)
// 	edge((-1, -2), (1, -2), [$b$], label-side: center)
// 	edge((-1, 1), (3, 4), [$h$], label-side: center)
// 	edge((1, -2), (3, 4), [$f$], label-side: center)
// 	edge((-1, 1), (1, -2), [$c$], label-side: center)
// 	edge((-2, -1), (0, -1), "--")
// 	edge((0, -1), (0, -3), "--")
// 	edge((0, 0), (0, -1), "--")
// 	edge((0, 0), (1, 2), "--")
// 	edge((0, 0), (2, 2), "--", bend: 34deg)
// 	edge((1, 2), (2, 2), "--")
// 	edge((0, 3), (1, 2), "--")
// 	edge((2, 2), (3, 1), "--")
// }))],
// scale(65%)[ #v(-300pt)#align(top, diagram({
// 	node((-1, -1), [$bullet$])
// 	node((-1, 1), [$bullet$])
// 	node((0, 1), [$bullet$])
// 	node((-2, 2), [$star$])
// 	node((-2, -2), [$bullet$])
// 	edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
// 	edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
// 	edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
// 	edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
// 	edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -36deg)
// 	edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
// 	edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
// 	edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
// 	edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 18deg)
// 	edge((-2, 2), (-2, -2), stroke: circ1col, bend: -8deg)
// 	edge((-2, -2), (-1, -1), "-@-", stroke: circ2col)
// 	edge((-1, -1), (-1, 1), stroke: circ2col, bend: -18deg)
// 	edge((-2, 2), (-1, 1), stroke: circ2col, bend: 18deg)
// 	edge((-2, 2), (-2, -2), stroke: circ2col, bend: -34deg)
// 	edge((-1, -1), (0, 1), "-@-", stroke: circ3col)
// 	edge((-1, 1), (-1, -1), stroke: circ3col, bend: -18deg)
// 	edge((-2, 2), (0, 1), stroke: circ3col, bend: -44deg)
// 	edge((-2, 2), (-1, 1), stroke: circ3col, bend: -18deg)
// 	edge((-2, 2), (-1, 1), stroke: circ4col, bend: -36deg)
// 	edge((-1, 1), (0, 1), "-@-", stroke: circ4col)
// 	edge((-2, 2), (0, 1), stroke: circ4col, bend: -26deg)
// }))] ,
//""
//)]]
//
= Motivating Game

== Game: Camels and Sharks

#block(breakable: false)[
  #columns(2)[
    #text(size:20.5pt)[
1. Pair up and pull out two pieces of paper 📜. One player will be camels 🐪 and the other sharks 🦈. 
  #mypause
2. Agree on a common road network, a number of #camel the #shark player needs to catch, $ell$, and a number of #shark the #shark player has, $s$.
  #mypause
3. Privately, the #camel choose a minimal trade route connecting all of the cities (spanning tree). 
  //Goods from every city must be able get to any other city by only roads the #camel are on. 
  The #shark choose a set of roads to lurk at.
  #mypause
4. Both players reveal their choices. The #shark win if they catch $ell$ many #camel. Else the #camel win.
  #mypause
]

#colbreak()
#meanwhile
Ex: If $ell=3$  then 🦈 wins.
#v(-50pt, weak: true)
#scale(x:80%, y:70%)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1))
	edge((1, 1), (1, -1))
	edge((-1, 1), (1, 1), [$🦈🐪$], label-side: center)
	edge((-1, 1), (-1, -1), [$🦈🐪$], label-side: center)
	edge((-1, -1), (1, -1), [$🦈🐪$], label-side: center)
	edge((-1, 1), (3, 3), [$🐪$], label-side: center)
	edge((1, -1), (3, 3), [$🦈$], label-side: center)
	edge((-1, 1), (1, -1))
}))] 
]
]

= Goal: Guaranteeing a 🦈 win

// #columns(2)[
// 🐪 will use the fewest edges if they select a spanning tree.
// #scale(90%)[
// #scale(80%,reflow:true)[#align(left, diagram({
// 	node((-1, -1), [$🏙$])
// 	node((-1, 1), [$🏙$])
// 	node((1, 1), [$🏙$])
// 	node((1, -1), [$🏙$])
// 	node((3, 3), [$🏙$])
// 	edge((3, 3), (1, 1))
// 	edge((1, 1), (1, -1))
// 	edge((-1, 1), (1, 1), [$🐪$], label-side: center)
// 	edge((-1, 1), (-1, -1), [$🐪$], label-side: center)
// 	edge((-1, -1), (1, -1), [$🐪$], label-side: center)
// 	edge((-1, 1), (3, 3), [$🐪$], label-side: center)
// 	edge((1, -1), (3, 3) )
// 	edge((-1, 1), (1, -1))
// }))]] 
// #mypause
// #colbreak()
// 🦈 need to intersect every spanning tree at least $ell$ many times. (Here $ell=2$)
// #scale(70%,reflow:true)[#align(left, diagram({
// 	node((-1, -1), [$🏙$])
// 	node((-1, 1), [$🏙$])
// 	node((1, 1), [$🏙$])
// 	node((1, -1), [$🏙$])
// 	node((3, 3), [$🏙$])
// 	edge((3, 3), (1, 1))
// 	edge((1, 1), (1, -1))
// 	edge((-1, 1), (1, 1), [$🦈🐪$], label-side: center)
// 	edge((-1, 1), (-1, -1), [$🦈🐪$], label-side: center)
// 	edge((-1, -1), (1, -1), [$🦈🐪$], label-side: center)
// 	edge((-1, 1), (3, 3), [$🦈🐪$], label-side: center)
// 	edge((1, -1), (3, 3)) 
// 	edge((-1, 1), (1, -1),[$🦈$], label-side: center)
// }))]]

== Solution
// Solution: 
#columns(2)[
+ Dualize the graph. 
  #mypause
  + Place vertex in each hollow region. 
  #mypause
  + Connect dual vertices if there is an edge separating the regions.
  #mypause
  - Note each cycle of the dual graph surrounds a vertex.

#meanwhile
Right:  A graph, $G$, in solid lines, its dual, $G^*$ in dotted. $star$ is one vertex.


//#todo[go through process of dualizing and put some 🦈 down]
#colbreak()
#meanwhile
#v(-124pt)
#scale(60%)[ #align(right, diagram({
	node((-1, -2), [$bullet$])
	node((-1, 1), [$bullet$])
	node((1, 1), [$bullet$])
	node((1, -2), [$bullet$])
	node((3, 4), [$bullet$])
	node((0, -1),[$square.filled.small$])
	node((0, 0), [$square.filled.small$])
	node((2, 2), [$square.filled.small$])
	node((1, 2), [$square.filled.small$])
	node((-2, -1), [$star$])
	node((0, -3), [$star$])
	node((3, 1), [$star$])
	node((0, 3), [$star$])
	edge((3, 4), (1, 1), [$g$], label-side: center)
	edge((1, 1), (1, -2), [$e$], label-side: center)
	edge((-1, 1), (1, 1), [$d$], label-side: center)
	edge((-1, 1), (-1, -2), [$a$], label-side: center)
	edge((-1, -2), (1, -2), [$b$], label-side: center)
	edge((-1, 1), (3, 4), [$h$], label-side: center)
	edge((1, -2), (3, 4), [$f$], label-side: center)
	edge((-1, 1), (1, -2), [$c$], label-side: center)
	edge((-2, -1), (0, -1), "--")
	edge((0, 0), (0, -0), "--")
	edge((0, 0), (1, 2), "--")
	edge((0, -1), (0, -3), "--")
	edge((0, -1), (0, 0), "--")
	edge((0, 0), (2, 2), "--", bend: 34deg)
	edge((1, 2), (2, 2), "--")
	edge((0, 3), (1, 2), "--")
	edge((2, 2), (3, 1), "--")
}))]
#v(60pt)
//#text(size:17pt)[Graph $G$ in solid lines, its dual, $G^*$ in dotted ($star$ is one vertex)]
]
// ]]
#pagebreak()
#columns(2)[
1. Dualize the graph. ✅ #mypause
// #todo[put check next to]
2. Place 🦈 on the edges crossed by $ell$ cycles of the dual graph.
#mypause

Right: Three chosen cycles of the dual graphs with sharks placed on respective edges. This will always win for $ell=3$.
#mypause

*Problem:* Only planar graphs have dual graphs. 
#mypause

*Solution:* Matroids!


#colbreak()
#meanwhile
#v(-124pt)
#scale(60%)[ #align(right, diagram( edge-stroke:2pt, {
	node((-1, -2), [$bullet$])
	node((-1, 1), [$bullet$])
	node((1, 1), [$bullet$])
	node((1, -2), [$bullet$])
	node((3, 4), [$bullet$])
	node((0, -1),[$square.filled.small$])
	node((0, 0), [$square.filled.small$])
	node((2, 2), [$square.filled.small$])
	node((1, 2), [$square.filled.small$])
	node((-2, -1), [$star$])
	node((0, -3), [$star$])
	node((3, 1), [$star$])
	node((0, 3), [$star$])
	edge((3, 4), (1, 1), [$g shark$], label-side: center)
	edge((1, 1), (1, -2), [$e shark$], label-side: center)
	edge((-1, 1), (1, 1), [$d shark$], label-side: center)
	edge((-1, 1), (-1, -2), [$a shark$], label-side: center)
	edge((-1, -2), (1, -2), [$b shark$], label-side: center)
	edge((-1, 1), (3, 4), [$h shark$], label-side: center)
	edge((1, -2), (3, 4), [$f$], label-side: center)
	edge((-1, 1), (1, -2), [$c shark$], label-side: center)
	edge((-2, -1), (0, -1), "--")
	edge((0, -1), (0, -3), "--")
	edge((0, 0), (0, -1), "--")
	edge((0, 0), (1, 2), "--")
	edge((0, 0), (2, 2), "--", bend: 34deg)
	edge((1, 2), (2, 2), "--")
	edge((0, 3), (1, 2), "--")
	edge((2, 2), (3, 1), "--")

	edge((-2, -1), (0, -1), "--", stroke: circ1col, bend: 18deg)
	edge((0, -1), (0, -3), "--", stroke: circ1col, bend: 18deg)

	edge((-0, 3), (1, 2), "--", stroke: circ2col, bend: 18deg)
	edge((1, 2), (0, 0), "--", stroke: circ2col, bend: 18deg)
	edge((0, -1), (0, 0), "--", stroke: circ2col, bend: -18deg)
	edge((0, -1), (-2, -1), "--", stroke: circ2col, bend: 18deg)

	edge((1, 2), (2, 2), "--", stroke: circ3col, bend: 18deg)
	edge((1, 2), (0, 0), "--", stroke: circ3col, bend: -18deg)
	edge((2, 2), (0, 0), "--", stroke: circ3col, bend: -18deg)
}))]
]
= Matroids
#block(breakable: false)[
  #block[#set text(size:23.49pt)
    A *matroid*, $cal(M)$, can be defined by a ground/edge set $cal(E)$ and a set of *circuits*, $cal(C) subset cal(P)(cal(E))$ or *bases*, $cal(B) subset cal(P)(cal(E))$. #mypause Matroids generalize (in)dependence relations.  #mypause Circuits generalize cycles on a graph. #mypause Bases generalize basis of vector spaces.
  ]
#mypause
    // notions of (in)dependence.
    // #todo[one way to view a matroid is a generalization of the cycles on a graph, *give cycle example*]
#grid(columns:(60%,auto), rows:(auto), gutter:10pt,
[#v(-10pt)#definition("Circuit axioms")[
  #v(-10pt)#text(size:21.6pt)[
    + $emptyset in.not cal(C)$
      - no  empty circuits 
    + if $C_1,C_2 in cal(C)$ and $C_1 subset.eq C_2$ then $C_1=C_2$, 
      - no circuit  may be a subset of another
    + if $C_1,C_2 in cal(C)$ and $e in C_1 inter C_2$ then there exists  $C_3 in cal(C)$ with $C_3 subset.eq  (C_1 union C_2) without {e}$.
      - called the circuit exchange axiom
  ]
]], 
  [#mypause Example: #box(baseline: (at: bottom, shift: 45%), diagram({
	node((-1, 0), [$bullet$])
	node((-1, -1), [$bullet$])
	node((0, -1), [$bullet$])
	node((0, 0), [$bullet$])
	edge((-1, 0), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (0, -1), [$b$], label-side: center)
	edge((0, -1), (0, 0), [$e$], label-side: center)
	edge((-1, 0), (0, 0), [$d$], label-side: center)
	edge((-1, 0), (0, -1), [$c$], label-side: center)
	edge((-1, 0), (-1, -1), stroke: circ1col, bend: -18deg)
	edge((-1, -1), (0, -1), stroke: circ1col, bend: -18deg)
	edge((-1, 0), (0, -1), stroke: circ1col, bend: 18deg)
	edge((-1, 0), (0, -1), stroke: circ2col, bend: -18deg)
	edge((-1, 0), (0, 0), stroke: circ2col, bend: 18deg)
	edge((0, -1), (0, 0), stroke: circ2col, bend: -18deg)
	edge((-1, 0), (0, 0), stroke: circ3col, bend: -18deg)
	edge((-1, 0), (-1, -1), stroke: circ3col, bend: 18deg)
	edge((-1, -1), (0, -1), stroke: circ3col, bend: 18deg)
	edge((0, -1), (0, 0), stroke: circ3col, bend: 18deg)
})) #h(10pt) #box(baseline: (at: bottom, shift: 45%))[
      - $cal(C)={colbf(circ1col,a b  c), colbf(circ3col,a b d e), colbf(circ2col,c d e)}$
        - $colbf(circ3col,a b d e) subset (colbf(circ1col,a b c) union colbf(circ2col,c d e) ) without c$
    ] ])
]

//#let tableGraphsScale=90%
//#table( 
//  columns: (1fr, auto, auto),
//  inset: 10pt,
//  align: horizon,
//  table.header( 
//scale(reflow: true, tableGraphsScale)[
//#align(center, diagram({
//	node((-1, 0), [$bullet$])
//	node((-1, -1), [$bullet$])
//	node((0, -1), [$bullet$])
//	node((0, 0), [$bullet$])
//	edge((-1, 0), (-1, -1),  label-side: center)
//	edge((-1, -1), (0, -1),  label-side: center)
//	edge((0, -1), (0, 0),  label-side: center)
//	edge((-1, 0), (0, 0),  label-side: center)
//	edge((-1, 0), (0, -1),  label-side: center)
//	edge((-1, 0), (-1, -1), stroke: color.hsl(0deg, 153, 153), bend: -18deg)
//	edge((-1, -1), (0, -1), stroke: color.hsl(0deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, -1), stroke: color.hsl(0deg, 153, 153), bend: 18deg)
//	edge((-1, 0), (0, -1), stroke: color.hsl(30deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, 0), stroke: color.hsl(30deg, 153, 153), bend: 18deg)
//	edge((0, -1), (0, 0), stroke: color.hsl(30deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, 0), stroke: color.hsl(240deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (-1, -1), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//	edge((-1, -1), (0, -1), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//	edge((0, -1), (0, 0), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//}))]
//    ,[*Graph, G*],[*Matroid, $cal(M)(G)$*]),
//
//scale(reflow: true, tableGraphsScale)[
//#align(center, diagram({
//	node((-1, 0), [$bullet$])
//	node((-1, -1), [$bullet$])
//	node((0, -1), [$bullet$])
//	node((0, 0), [$bullet$])
// }))]
//  , [ Vertices, $V(G)$ ] , [], 
//scale(reflow: true, tableGraphsScale)[
//#align(center, diagram({
//	node((-1, 0), [])
//	node((-1, -1), [])
//	node((0, -1), [])
//	node((0, 0), [])
//	edge((-1, 0), (-1, -1),  label-side: center)
//	edge((-1, -1), (0, -1),  label-side: center)
//	edge((0, -1), (0, 0),  label-side: center)
//	edge((-1, 0), (0, 0),  label-side: center)
//	edge((-1, 0), (0, -1),  label-side: center)
// }))], [ Edges, $E(G)$ ], [ Edges, $cal(E)(cal(M)(G))$ ],
//scale(reflow: true, tableGraphsScale)[
//#box[#align(center, diagram({
//	node((-1, 0), [])
//	node((-1, -1), [])
//	node((0, -1), [])
//	node((0, 0), [])
//	edge((-1, 0), (-1, -1), stroke: color.hsl(0deg, 153, 153), bend: -18deg)
//	edge((-1, -1), (0, -1), stroke: color.hsl(0deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, -1), stroke: color.hsl(0deg, 153, 153), bend: 18deg)
//	edge((-1, 0), (0, -1), stroke: color.hsl(30deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, 0), stroke: color.hsl(30deg, 153, 153), bend: 18deg)
//	edge((0, -1), (0, 0), stroke: color.hsl(30deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (0, 0), stroke: color.hsl(240deg, 153, 153), bend: -18deg)
//	edge((-1, 0), (-1, -1), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//	edge((-1, -1), (0, -1), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//	edge((0, -1), (0, 0), stroke: color.hsl(240deg, 153, 153), bend: 18deg)
//}))]], [ Cycles ], [ Circuits, $cal(C)(cal(M)(G))$ ],
//box(scale(reflow: true, tableGraphsScale)[
//#align(center, diagram({
//	node((-1, 0), [])
//	node((-1, -1), [])
//	node((0, -1), [])
//	node((0, 0), [])
//	edge((-1, 0), (-1, -1),  label-side: center)
//	// edge((-1, -1), (0, -1),  label-side: center)
//	// edge((0, -1), (0, 0),  label-side: center)
//	edge((-1, 0), (0, 0),  label-side: center)
//	edge((-1, 0), (0, -1),  label-side: center)
// }))]) + " , " + box(scale(reflow: true, tableGraphsScale)[
//#align(center, diagram({
//	node((-1, 0), [])
//	node((-1, -1), [])
//	node((0, -1), [])
//	node((0, 0), [])
//	edge((-1, 0), (-1, -1),  label-side: center)
//	 edge((-1, -1), (0, -1),  label-side: center)
//	// edge((0, -1), (0, 0),  label-side: center)
//    edge((-1, 0), (0, 0),  label-side: center)
//	// edge((-1, 0), (0, -1),  label-side: center)
// }))]) +" , "+ [ $dots$ ]
// , [ Spanning trees ], [ Bases, $cal(B)(cal(M)(G))$ ],
//)

// #text(size:20pt)[For a set $S$, $cal(P)(S)=2^cal(S)$  is the  set of subsets of $S$. Ex: $cal(P)({1,2})={{},{1},{2},{1,2}}$.]

#pagebreak()

// #linebreak() Answer: Matroids and symbolic powers

// #todo[put 🐪  on a spanning tree]
// [

== Matroids

#[ #set text(size:24pt)
//- $A in cal(P)(cal(E))$ is *dependent* if $A$ contains some circuit as a subset. 
//  #mypause
//  - Circuits are minimal dependent sets.
//  #mypause
//  - Else $A$ is *independent*. 
//    - Maximal independent sets are called *bases*, $cal(B)$.
//  #mypause

// #pagebreak()
- For a graph, cycle #sym.arrow circuit, spanning tree #sym.arrow basis.
  - Ex: #box(baseline: (at: bottom, shift: 45%), scale(80%,reflow:true)[#diagram({
	node((-1, 0), [$bullet$])
	node((-1, -1), [$bullet$])
	node((0, -1), [$bullet$])
	node((0, 0), [$bullet$])
	edge((-1, 0), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (0, -1), [$b$], label-side: center)
	edge((0, -1), (0, 0), [$e$], label-side: center)
	edge((-1, 0), (0, 0), [$d$], label-side: center)
	edge((-1, 0), (0, -1), [$c$], label-side: center)
})]), #h(10pt) #box(baseline: (at: bottom, shift: 45%))[$cal(C)={a b  c, a b d e, c d e}$ // $=> a b c d$ is dependent

$cal(B) = { a b d, a b e, a c d, dots}$] // => a b $ is independent]
      // - Note $a b d e subset (a b c union c d e ) without c$
  #mypause
#pagebreak()
- For a matrix, maximal set of linearly independent columns #sym.arrow basis.
  - Ex: $mat(delim: "[", augment:#(hline:1),a,b,c,d;
      1,0,1,0; 
      0,0,1,1),$ $cal(B)={a c, a d, c d}$, $cal(C)={b,a c d}$.
]
#pagebreak()
#grid(columns:(auto,auto), gutter:50pt,
v(20pt)+scale(120%)[#align(center, diagram({
 	node((0, 3), [$colbf(circ1col,emptyset)$])
 	node((-1, 2), [$colbf(circ1col,a)$])
 	node((0, 2), [$colbf(circ1col,b)$])
 	node((1, 2), [$colbf(circ1col,c)$])
 	node((-1, 1), [$colbf(circ2col,a b)$])
 	node((0, 1), [$ colbf(circ2col,a c)$])
 	node((1, 1), [$colbf(circ3col,b c)$])
 	node((0, 0), [$colbf(circ4col, a b c)$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	//edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
,
[
  - #colbf(circ2col,"Bases")
    - ${a b, a c}$
    - Always of size $"rank"(cal(M))$
  - #colbf(circ1col,"Independent")
    - ${emptyset, a, b, c, a b, a c}$
    - subsets of #colbf(circ2col,"Bases")
  - #colbf(circ3col,"Circuits")
    - ${b c}$
  - #colbf(circ4col,"Dependent")
    - ${b c, a b c}$
    - supersets of #colbf(circ3col,"Circuits") 
]
)
== Terminology
- *Rank*: $"rank"(E)=max_(I in cal(I)(cal(M))) {|I|: I subset E}$ #mypause
  -  Size of largest independent subset.#mypause
- *Restriction*: $cal(E)(cal(M)|_E)=E$, $cal(I)(cal(M)|_E) = cal(I)(cal(M)) inter E$#mypause
- The *girth* of a matroid is the size of its smallest circuit.#mypause
- The *direct sum*, $plus.o$, of matroids, $cal(C)(cal(M) plus.o cal(N))=cal(C)(cal(M)) union.sq cal(C)(cal(N))$

== Solutions
#block(breakable: false)[
We would like a solution that uses the fewest possible sharks (degree-minimal solution). 
#mypause
This is hard. 
#mypause
Instead we find solutions such that removing any shark no longer has the sharks always winning (minimal solution or #shark solution). 
// #todo[ give simple example on square with line]
// Just like planar graphs, we have duals.
// #todo[give graph of this]

// #todo[Move somewhere]
#mypause
Non-ex: If $ell=3$  then 🦈 might not win.
#v(-65pt, weak: true)
#grid(columns:(auto, auto,auto), rows: (auto,auto), align: top,
scale(50%)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1))
	edge((1, 1), (1, -1))
	edge((-1, 1), (1, 1), [$🦈🐪$], label-side: center)
	edge((-1, 1), (-1, -1), [$🦈🐪$], label-side: center)
	edge((-1, -1), (1, -1), [$🦈🐪$], label-side: center)
	edge((-1, 1), (3, 3), [$🐪$], label-side: center)
	edge((1, -1), (3, 3), [$🦈$], label-side: center)
	edge((-1, 1), (1, -1))
}))] 
,scale(50%)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1),[$🐪$], label-side: center)
	edge((1, 1), (1, -1),[$🐪$], label-side: center)
	edge((-1, 1), (1, 1), [$🦈$], label-side: center)
	edge((-1, 1), (-1, -1), [$🦈🐪$], label-side: center)
	edge((-1, -1), (1, -1), [$🦈$], label-side: center)
	edge((-1, 1), (3, 3))
	edge((1, -1), (3, 3), [$🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$🐪$], label-side: center)
}))],
mypause+
v(20pt)+[Minimal solution for $ell=3$]+v(-100pt)+scale(50%)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1),[$🦈$], label-side: center)
	edge((1, 1), (1, -1),[$🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$🦈$], label-side: center)
	edge((-1, 1), (-1, -1), [$🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$🦈$], label-side: center)
	edge((1, -1), (3, 3), [$🦈$], label-side: center)
	edge((-1, 1), (1, -1))
}))]
)]
#pagebreak()
= Duals
#v(-30pt)
#definition("Dual Matroid")[
  $cal(M)^*$ is the dual of $cal(M)$ iff $cal(B)(cal(M)^*)={cal(E) without B : B in cal(B)(cal(M))}$
]
#mypause
#v(-20pt)
*Fact*: the circuits of the dual matroid (co-circuits) are the minimal subsets of $cal(E)$ that intersect every basis at least once. 
#v(-5pt)
#mypause
- When $ell=1$ these solve our easier problem. 
  - Solutions such that removing any shark no longer has the sharks always winning (minimal solution). 
#pagebreak()

== Duals
// - For a graph, cycle #sym.arrow circuit, spanning tree #sym.arrow basis.
  - For #box(baseline: (at: bottom, shift: 45%), diagram({
	node((-1, 0), [$bullet$])
	node((-1, -1), [$bullet$])
	node((0, -1), [$bullet$])
	node((0, 0), [$bullet$])
	edge((-1, 0), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (0, -1), [$b$], label-side: center)
	edge((0, -1), (0, 0), [$e$], label-side: center)
	edge((-1, 0), (0, 0), [$d$], label-side: center)
	edge((-1, 0), (0, -1), [$c$], label-side: center)
})), #h(10pt) #box(baseline: (at: bottom, shift: 45%))[$cal(C)={a b  c, a b d e, c d e}$,

$cal(B)={ a b d, a b e, a c d, a c e, b c d, b c e, dots }$]
      // - Note $a b d e subset (a b c union c d e ) without c$
    - *$cal(B^*)$*$={c e, c d, b e, b d, a e, a d, dots}$
    #mypause
// - For a matrix, maximal set of linearly independent columns #sym.arrow basis.
  - For $mat(delim: "[", augment:#(hline:1),a,b,c,d;
      1,0,1,0; 
      0,0,1,1)$, $cal(C)={b,a c d}$, and $cal(B)={a c, a d, c d}$.
    - *$cal(B^*)$*$={b d, b c, a b}$
#pagebreak()

#grid(columns:(auto,auto,auto), gutter:50pt,
v(20pt)+scale(120%)[#align(center, diagram({
 	node((0, 3), [$colbf(circ1col,emptyset)$])
 	node((-1, 2), [$colbf(circ1col,a)$])
 	node((0, 2), [$colbf(circ1col,b)$])
 	node((1, 2), [$colbf(circ1col,c)$])
 	node((-1, 1), [$colbf(circ2col,a b)$])
 	node((0, 1), [$ colbf(circ2col,a c)$])
 	node((1, 1), [$colbf(circ3col,b c)$])
 	node((0, 0), [$colbf(circ4col, a b c)$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	//edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
,
[ #set align(horizon)
#scale(380%,reflow:true)[#v(20pt)$xarrow("Dualize")$]
  - #colbf(circ1col,"Independent")
  - #colbf(circ2col,"Bases")
  - #colbf(circ3col,"Circuits")
  - #colbf(circ4col,"Dependent")
]
,
v(20pt)+scale(120%)[#align(center, diagram({
 	node((0, 3), [$colbf(circ1col,emptyset)$])
 	node((-1, 2), [$colbf(circ3col,a)$])
 	node((0, 2), [$colbf(circ2col,b)$])
 	node((1, 2), [$colbf(circ2col,c)$])
 	node((-1, 1), [$colbf(circ4col,a b)$])
 	node((0, 1), [$ colbf(circ4col,a c)$])
 	node((1, 1), [$colbf(circ3col,b c)$])
 	node((0, 0), [$colbf(circ4col, a b c)$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	//edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
)


#pagebreak()
#v(-20pt)
#definition("Dual Matroid")[
  $cal(M)^*$ is the dual of $cal(M)$ iff $cal(B)(cal(M)^*)={cal(E) without B : B in cal(B)(cal(M))}$
]
#v(-20pt)
When $ell=1$ circuits of these are our minimal solutions.#mypause
- What about when $ell>1$?#mypause
  - Use multiple co-circuits!#mypause
#v(-15pt)
*Solution*: 
1. Dualize the #strike(stroke:3pt+razRed)[graph] matroid. 
// #todo[put check next to]
2. Place 🦈 on the edges crossed by $ell$ #strike(stroke:3pt+razRed)[cycles] circuits of the dual #strike(stroke:3pt + razRed)[graph] matroid.#mypause
#v(-10pt)
*Problem*: Doesn't give minimal solutions 😢#mypause
#v(-10pt)
Solution: *Elongations*!


== Elongation

#definition("Elongation")[
  The $ell$th *elongation* of $cal(M)$ has 

  $cal(I)(cal(M)) = { I union E : I in cal(I)(cal(M)), E in binom(cal(E)(cal(M)), ell)}.$

  Also, the $ell$th *elongation* of $cal(M)$, $cal(M)^((ell))$, has as dependent sets the subsets of $cal(E)$ that intersect every co-basis at least $ell+1$ many times.
]
#pagebreak()

#block(breakable:false)[
Example: $ell=1$
#v(-50pt)
#grid(rows:(auto), columns:(auto,auto,auto),
 scale(70%)[#align(center, diagram({
 	node((0  , 3) , [$colbf(circ1col , emptyset)$])
 	node((-1 , 2) , [$colbf(circ1col , a)$])
 	node((0  , 2) , [$colbf(circ2col, b)$])
 	node((1  , 2) , [$colbf(circ2col, c)$])
 	node((-1 , 1) , [$ a b$])
 	node((0  , 1) , [$ a c$])
 	node((1, 1), [$b c$])
 	node((0, 0), [$a b c$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
 ,
[ #set align(horizon)
#scale(520%,reflow:true)[#sym.arrow]
]
 ,
 scale(70%)[#align(center, diagram({
 	node((0, 3), [$colbf(circ1col,emptyset)$])
 	node((-1, 2), [$colbf(circ1col,a)$])
 	node((0, 2), [$colbf(circ1col,b)$])
 	node((1, 2), [$colbf(circ1col,c)$])
 	node((-1, 1), [$colbf(circ1col,a b)$])
 	node((0, 1), [$ colbf(circ1col,a c)$])
 	node((1, 1), [$colbf(circ2col,b c)$])
 	node((0, 0), [$a b c$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
 )
#v(-50pt)
- #colbf(circ1col,"independent"), #colbf(circ2col,"circuits")#mypause
- Note: The second to last elongation has a single circuit 
 ]
#pagebreak()
#theorem("C-Sequence")[
  // Sets that intersect every cobasis $ell$ times are of the  form $union.big_(i=0)^ell C_i$ where 
  // $"SFP"_ell (I_cal(M))$ 
  The dependent sets of $cal(M)^((ell))$ consists of $C_1 union C_2 union ... union C_(ell+1)$  where  
  each $C_i$ is a circuit and we add at least an edge every time we union on another circuit. Call such a sequence of circuits a *C-sequence*.
  #cite(<Mantero2026>)
]
#mypause
#text(size:28pt)[So we need to find the minimal dependent sets of $cal(M)^((ell-1))$, i.e., its circuits.]

#pagebreak()

#block(breakable: false)[
Example of dependent sets of $cal(M)^((2))$:
// We would like a solution that uses the fewest possible sharks. This is hard though, what we do is we find solutions such that removing any shark no longer has the sharks winning. 
#scale(100%)[#columns(2)[
  Non-minimal: #text(size:22pt)[$a b c d e f g h in.not cal(C)(cal(M)^((2)))$]
// http://localhost:8000/#r=typst&q=WzAsNSxbMCwxLCJidWxsZXQiXSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMiwyLCJidWxsZXQiXSxbMCwyLCJjIiwxLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsxLDAsImEiLDEseyJjdXJ2ZSI6Miwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsxLDIsImIiLDEseyJjdXJ2ZSI6LTIsInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiwzLCJlIiwxLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDMsImQiLDEseyJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzMsNCwiZyIsMSx7InN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiw0LCJmIiwxLHsiY3VydmUiOi0yLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsNCwiaCIsMSx7ImN1cnZlIjoxLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsMSwiIiwyLHsiY29sb3VyIjpbMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMSwyLCIiLDIseyJjb2xvdXIiOlswLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDIsIiIsMCx7ImN1cnZlIjotMSwiY29sb3VyIjpbMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbNCwzLCIiLDIseyJjdXJ2ZSI6MSwiY29sb3VyIjpbMzAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzMsMiwiIiwyLHsiY3VydmUiOjEsImNvbG91ciI6WzMwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsyLDQsIiIsMix7ImNvbG91ciI6WzMwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDMsIiIsMix7ImN1cnZlIjoxLCJjb2xvdXIiOls2MCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMyw0LCIiLDIseyJjdXJ2ZSI6MSwiY29sb3VyIjpbNjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsNCwiIiwyLHsiY29sb3VyIjpbNjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV1d
#align(center, diagram({
	node((1, 0), [$bullet$])
	node((1, -1), [$bullet$])
	node((2, -1), [$bullet$])
	node((2, 0), [$bullet$])
	node((3, 1), [$bullet$])
	edge((1, 0), (2, -1), [$c$], label-side: center)
	edge((1, -1), (1, 0), [$a$], label-side: center, bend: -36deg)
	edge((1, -1), (2, -1), [$b$], label-side: center, bend: 36deg)
	edge((2, -1), (2, 0), [$e$], label-side: center)
	edge((1, 0), (2, 0), [$d$], label-side: center)
	edge((2, 0), (3, 1), [$g$], label-side: center)
	edge((2, -1), (3, 1), [$f$], label-side: center, bend: 36deg)
	edge((1, 0), (3, 1), [$h$], label-side: center, bend: -18deg)
	edge((1, 0), (1, -1), stroke: circ1col)
	edge((1, -1), (2, -1), stroke: circ1col)
	edge((1, 0), (2, -1), stroke: circ1col, bend: 18deg)
	edge((3, 1), (2, 0), stroke: circ4col, bend: -18deg)
	edge((2, 0), (2, -1), stroke: circ4col, bend: -18deg)
	edge((2, -1), (3, 1), stroke: circ4col)
	edge((1, 0), (2, 0), stroke: circ2col, bend: -18deg)
	edge((2, 0), (3, 1), stroke: circ2col, bend: -18deg)
	edge((1, 0), (3, 1), stroke: circ2col)
}))
#colbreak()
  #mypause
Minimal: $a b c d e g h in cal(C)(cal(M^((2))))$
// http://localhost:8000/#r=typst&q=WzAsNSxbMCwxLCJidWxsZXQiXSxbMCwwLCJidWxsZXQiXSxbMSwwLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMiwyLCJidWxsZXQiXSxbMCwyLCJjIiwxLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsxLDAsImEiLDEseyJjdXJ2ZSI6Miwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsxLDIsImIiLDEseyJjdXJ2ZSI6LTIsInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiwzLCJlIiwxLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDMsImQiLDEseyJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzMsNCwiZyIsMSx7InN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiw0LCJmIiwxLHsiY3VydmUiOi0yLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsNCwiaCIsMSx7ImN1cnZlIjoxLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsMSwiIiwyLHsiY29sb3VyIjpbMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMSwyLCIiLDIseyJjb2xvdXIiOlswLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDIsIiIsMCx7ImN1cnZlIjotMSwiY29sb3VyIjpbMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMCwzLCIiLDIseyJjdXJ2ZSI6MSwiY29sb3VyIjpbNjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzMsNCwiIiwyLHsiY3VydmUiOjEsImNvbG91ciI6WzYwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDQsIiIsMix7ImNvbG91ciI6WzYwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDIsIiIsMix7ImN1cnZlIjoxLCJjb2xvdXIiOlsxMjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsMywiIiwyLHsiY3VydmUiOi0xLCJjb2xvdXIiOlsxMjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzMsMiwiIiwyLHsiY3VydmUiOi0xLCJjb2xvdXIiOlsxMjAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV1d
#align(center, diagram({
	node((1, 0), [$bullet$])
	node((1, -1), [$bullet$])
	node((2, -1), [$bullet$])
	node((2, 0), [$bullet$])
	node((3, 1), [$bullet$])
	edge((1, 0), (2, -1), [$c$], label-side: center)
	edge((1, -1), (1, 0), [$a$], label-side: center, bend: -36deg)
	edge((1, -1), (2, -1), [$b$], label-side: center, bend: 36deg)
	edge((2, -1), (2, 0), [$e$], label-side: center)
	edge((1, 0), (2, 0), [$d$], label-side: center)
	edge((2, 0), (3, 1), [$g$], label-side: center)
	edge((2, -1), (3, 1), [$f$], label-side: center, bend: 36deg)
	edge((1, 0), (3, 1), [$h$], label-side: center, bend: -18deg)
	edge((1, 0), (1, -1), stroke: circ1col)
	edge((1, -1), (2, -1), stroke: circ1col)
	edge((1, 0), (2, -1), stroke: circ1col, bend: 18deg)
	edge((1, 0), (2, 0), stroke: circ2col, bend: -18deg)
	edge((2, 0), (3, 1), stroke: circ2col, bend: -18deg)
	edge((1, 0), (3, 1), stroke: circ2col)
	edge((1, 0), (2, -1), stroke: circ3col, bend: -18deg)
	edge((1, 0), (2, 0), stroke: circ3col, bend: 18deg)
	edge((2, 0), (2, -1), stroke: circ3col, bend: 18deg)
}))
]
#mypause
Note $colbf(circ1col,a b c) union  colbf(circ2col, d g h) union colbf(circ4col, e f g) supset colbf(circ1col, a b c) union colbf(circ2col, d g h) union colbf(circ3col, e c d)$
]]

== Fundamental Circuits


#definition("Fundamental Circuit")[
  For any basis $B$ and any external element, $e in cal(E) without B$, there exists a unique circuit $C$ such that $e in C$ and $C subset B union e$.
]
#mypause
#grid(rows:(auto),columns:(auto,auto), gutter:35pt,
  scale(175%,reflow:true)[#align(center, diagram({
	node((-1, 0), [$bullet$])
	node((-1, -1), [$bullet$])
	node((0, -1), [$bullet$])
	node((0, 0), [$bullet$])
	edge((-1, 0), (-1, -1), [$a$], label-side: center, "~")
	edge((-1, -1), (0, -1), [$b$], label-side: center)
	edge((0, -1), (0, 0), [$e$], label-side: center)
	edge((-1, 0), (0, 0), [$d$], label-side: center, "~")
	edge((-1, 0), (0, -1), [$c$], label-side: center, "~")
	edge((-1, 0), (-1, -1), stroke: circ1col, bend: -18deg)
	edge((-1, -1), (0, -1), stroke: circ1col, bend: -28deg, "-@-")
	edge((-1, 0), (0, -1), stroke: circ1col, bend: 18deg)
	edge((-1, 0), (0, -1), stroke: circ2col, bend: -18deg)
	edge((-1, 0), (0, 0), stroke: circ2col, bend: 18deg)
	edge((0, -1), (0, 0), stroke: circ2col, bend: -22deg, "-@-")
}))]
,
[On Left: 
  - $underbrace(a)underbrace(c)underbrace(d)$ is a spanning tree/basis. 
  #mypause
  - Fundamental circuits $#colbf(circ1col,"abc") subset a c d union b$ and $#colbf(circ2col,"cde") subset a c d union e$. 
  #mypause
  - External elements have $underparen("dotted", bullet)$ edges.
  - Notation: $(#colbf(circ1col,"abc"),#colbf(circ2col,"cde"))="fundCirc"(underbrace(a)underbrace(c)underbrace(d),#colbf(circ1col,"b")#colbf(circ2col,"e"))$
]
)

== Minimal Solutions
#[
  #set align(horizon)
#theorem("Build From Common Basis")[
  Minimal solutions are the unions of fundamental circuits along a common basis. #cite(supplement: "soon to be on arXiv",<crosby26>)
]
]
#pagebreak()
#block(breakable:false)[
Minimal solution for $ell=3$ from co-basis "bdhf":
#v(-20pt)
#grid(columns:(180pt,auto,auto), rows: (auto,auto), gutter:5pt,
  grid.cell(rowspan:2)[
    #scale(80%,reflow:true)[ #align(right, diagram({
       node((-1, -1), [$bullet$])
       node((-1, 1), [$bullet$])
       node((0, 1), [$bullet$])
       node((-2, 2), [$star$])
       node((-2, -2), [$bullet$])
       edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
       edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
       edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
       edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
       edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -36deg)
       edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
       edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
       edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
       edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ1col, bend: -8deg)
       edge((-2, -2), (-1, -1), "-@-", stroke: circ2col)
       edge((-1, -1), (-1, 1), stroke: circ2col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ2col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ2col, bend: -34deg)
       edge((-1, -1), (0, 1), "-@-", stroke: circ3col)
       edge((-1, 1), (-1, -1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (0, 1), stroke: circ3col, bend: -44deg)
       edge((-2, 2), (-1, 1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ4col, bend: -36deg)
       edge((-1, 1), (0, 1), "-@-", stroke: circ4col)
       edge((-2, 2), (0, 1), stroke: circ4col, bend: -26deg)
    }))]
  ],
[#mypause $#colbf(circ1col,"ab") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")=cal(E) without c$
#v(-20pt)
#mypause
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c$], label-side: center)
}))]],
[ #mypause
  $#colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")= cal(E) without a$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
}))]],
[ #mypause
  $#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf")=cal(E) without g$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g$], label-side: center)
}))]],
[$#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ4col,"hgf") = cal(E) without  e$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
}))]],
)
]
//  #align(center, diagram(edge-stroke:1.2mm,{
//  	node((-1, -1), [$bullet$])
//  	node((1, -1), [$bullet$])
//  	node((-1, 1), [$bullet$])
//  	node((1, 1), [$bullet$])
//  	node((3, 3), [$bullet$])
//  	edge((-1, -1), (-1, 1), "~")
//  	edge((-1, 1), (1, -1), "~")
//  	edge((-1, 1), (1, 1), "~")
//  	edge((1, -1), (1, 1))
//  	edge((-1, -1), (1, -1))
//  	edge((-1, 1), (3, 3), "~")
//  	edge((1, 1), (3, 3))
//  	edge((3, 3), (1, -1))
//  	edge((-1, 1), (-1, -1), shift: -0.15, stroke: circ1col)
//  	edge((-1, -1), (1, -1), shift: -0.15, "-@-", stroke: circ1col)
//  	edge((-1, 1), (1, -1), shift: 0.05, stroke: circ1col)
//  	edge((-1, 1), (1, 1), shift: 0.15, stroke: circ2col)
//  	edge((-1, 1), (1, -1), shift: -0.05, stroke: circ2col)
//  	edge((1, 1), (1, -1), shift: 0.15, "-@-", stroke: circ2col)
//  	edge((-1, 1), (1, 1), shift: -0.1, stroke: circ3col)
//  	edge((-1, 1), (3, 3), shift: 0.05, stroke: circ3col)
//  	edge((1, 1), (3, 3), shift: -0.05, "-@-", stroke: circ3col)
//  	edge((-1, 1), (1, -1), shift: -0.15, stroke: circ4col)
//  	edge((1, -1), (3, 3), shift: -0.15, "-@-", stroke: circ4col)
//  	edge((-1, 1), (3, 3), shift: 0.15, stroke: circ4col)
//  }))
== Sketch of Proof
#[
#set enum(numbering: "A.")
#set text(size:23pt)
+ Use a theorem of Asche #cite(<Asche1966>) that you can refine any C-sequence to a C-sequence that remains a C-sequence after any reordering. #mypause
#v(-20pt)
  #grid(rows:(auto,auto), columns:(28%, auto,auto),
  scale(107%,reflow:true)[
    // http://localhost:8000/#r=typst&q=WzAsNSxbMSwwLCJidWxsZXQiXSxbMCwwLCJidWxsZXQiXSxbMCwxLCJidWxsZXQiXSxbMSwxLCJidWxsZXQiXSxbMiwyLCJidWxsZXQiXSxbMSwwLCIiLDAseyJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzEsMiwiIiwyLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDMsIiIsMCx7Im9mZnNldCI6LTEsInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiwzLCIiLDEseyJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzIsMCwiIiwyLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsyLDQsIiIsMix7InN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMyw0LCIiLDIseyJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzAsNCwiIiwyLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsyLDEsIiIsMix7ImN1cnZlIjoxLCJjb2xvdXIiOlswLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsxLDAsIiIsMix7ImN1cnZlIjoxLCJjb2xvdXIiOlswLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsyLDAsIiIsMix7ImN1cnZlIjoxLCJjb2xvdXIiOlszMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiwzLCIiLDIseyJjdXJ2ZSI6LTEsImNvbG91ciI6WzMwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFszLDAsIiIsMix7ImN1cnZlIjotMSwiY29sb3VyIjpbMzAsNjAsNjBdLCJzdHlsZSI6eyJoZWFkIjp7Im5hbWUiOiJub25lIn19fV0sWzIsMywiIiwyLHsib2Zmc2V0IjotMSwiY29sb3VyIjpbMCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMywwLCIiLDIseyJvZmZzZXQiOi0xLCJjb2xvdXIiOlswLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFsyLDAsIiIsMix7Im9mZnNldCI6MSwiY29sb3VyIjpbMjQwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dLFswLDMsIiIsMix7ImNvbG91ciI6WzI0MCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMiw0LCIiLDEseyJjdXJ2ZSI6LTEsImNvbG91ciI6WzI0MCw2MCw2MF0sInN0eWxlIjp7ImhlYWQiOnsibmFtZSI6Im5vbmUifX19XSxbMyw0LCIiLDEseyJjdXJ2ZSI6MSwiY29sb3VyIjpbMjQwLDYwLDYwXSwic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoibm9uZSJ9fX1dXQ==
#align(center, diagram({
	node((0, -1), [$bullet$])
	node((-1, -1), [$bullet$])
	node((-1, 0), [$bullet$])
	node((0, 0), [$bullet$])
	node((1, 1), [$bullet$])
	edge((-1, -1), (0, -1), [$a$], label-side: center)
	edge((-1, -1), (-1, 0), [$b$], label-side: center)
	edge((0, -1), (0, 0), shift: 0.05, [$c$], label-side: center)
	edge((-1, 0), (0, -1), [$d$], label-side: center)
	edge((-1, 0), (1, 1), [$e$], label-side: center)
	edge((0, 0), (1, 1), [$f$], label-side: center)
	edge((0, -1), (1, 1), [$g$], label-side: center)
	edge((-1, 0), (0, 0), [$h$], label-side: center)
	edge((-1, 0), (-1, -1), stroke: circ1col, bend: -18deg)
	edge((-1, -1), (0, -1), stroke: circ1col, bend: -18deg)
	edge((-1, 0), (0, -1), stroke: circ2col, bend: -18deg)
	edge((-1, 0), (0, 0), stroke: circ2col, bend: 18deg)
	edge((0, 0), (0, -1), stroke: circ2col, bend: 18deg)
	edge((-1, 0), (0, 0), shift: 0.05, stroke: circ1col)
	edge((0, 0), (0, -1), shift: 0.05, stroke: circ1col)
	edge((-1, 0), (0, -1), shift: -0.05, stroke: circ3col)
	edge((0, -1), (0, 0), stroke: circ3col)
	edge((-1, 0), (1, 1), stroke: circ3col, bend: 8deg)
	edge((0, 0), (1, 1), stroke: circ3col, bend: -8deg)
}))]
,
[ #set align(horizon)
#h(-40pt)#scale(400%,reflow:true)[#xarrow("Asche")]
]
,
  scale(107%,reflow:true)[
#align(center, diagram({
	node((0, -1), [$bullet$])
	node((-1, -1), [$bullet$])
	node((-1, 0), [$bullet$])
	node((0, 0), [$bullet$])
	node((1, 1), [$bullet$])
	edge((-1, -1), (0, -1), [$a$], label-side: center)
	edge((-1, -1), (-1, 0), [$b$], label-side: center)
	edge((0, -1), (0, 0), shift: 0.05, [$c$], label-side: center)
	edge((-1, 0), (0, -1), [$d$], label-side: center)
	edge((-1, 0), (1, 1), [$e$], label-side: center)
	edge((0, 0), (1, 1), [$f$], label-side: center)
	edge((0, -1), (1, 1), [$g$], label-side: center)
	edge((-1, 0), (0, 0), [$h$], label-side: center)
	edge((-1, 0), (-1, -1), stroke: circ1col, bend: -18deg)
	edge((-1, -1), (0, -1), stroke: circ1col, bend: -18deg)
	edge((-1, 0), (0, -1), stroke: circ2col, bend: -18deg)
	edge((-1, 0), (0, 0), stroke: circ2col, bend: 18deg)
	edge((0, 0), (0, -1), stroke: circ2col, bend: 18deg)
	edge((-1, 0), (0, 0), shift: 0.05, stroke: circ1col)
	edge((0, 0), (0, -1), shift: 0.05, stroke: circ1col)
	// edge((-1, 0), (0, -1), shift: -0.05, stroke: circ3col)
	edge((-1, 0), (0, 0), stroke: circ4col, bend:-18deg)
	edge((-1, 0), (1, 1), stroke: circ4col, bend: 8deg)
	edge((0, 0), (1, 1), stroke: circ4col, bend: -8deg)
}))]
,
     [- $(colbf(circ1col,"abch"),colbf(circ2col,"cdh"),colbf(circ3col,"cdef"))$ is a C-sequence while $(colbf(circ1col,"abch"),colbf(circ3col,"cdef"),colbf(circ2col,"cdh"))$  is not.]
, []
,
text(size:20.4pt)[ #v(15pt)#mypause
- Every circuit in our returned C-sequence has an element in no other circuit in the returned C-sequence: $a, d, f$ -- call *Uncovered* 
]
)
]

#pagebreak()

#[
#set enum(numbering: "A.")
+ Use a theorem of Asche #cite(<Asche1966>) that you can refine any C-sequence to a C-sequence that remains a C-sequence after any reordering. ✅
+ Show that any C-sequence of a circuit of $cal(M)^((ell-1))$ remains a C-sequence of a circuit in $cal(M)^((ell-1))$ after applying step A. #mypause
+ Show that any subsequence, D, of a C-sequence from step B is a circuit of $cal(M)^((|D|-1))$. #mypause
+ Second to last elongation of a matroid has a single circuit. #mypause
  -  For any basis,  unioning all fundamental circuits along this basis gives you a C-sequence for this unique circuit. #mypause
    - Is of the form from step B. #mypause
  - Step C then gives the result.
]

// == Review
// 
// #block(breakable: false)[
// #grid(columns:(70pt,auto,auto,170pt), rows: (auto),
//   [Original graph in solid and its dual in dotted. $star$ is a single vertex.]
//   ,
// [#v(-100pt)
// #scale(50%)[ #align(center, diagram({
// 	node((-1, -2), [$bullet$])
// 	node((-1, 1), [$bullet$])
// 	node((1, 1), [$bullet$])
// 	node((1, -2), [$bullet$])
// 	node((3, 4), [$bullet$])
// 	node((0, -1), [$bullet$])
// 	node((0, 0), [$bullet$])
// 	node((2, 2), [$bullet$])
// 	node((1, 2), [$bullet$])
// 	node((-2, -1), [$star$])
// 	node((0, -3), [$star$])
// 	node((3, 1), [$star$])
// 	node((0, 3), [$star$])
// 	edge((3, 4), (1, 1), [$g$], label-side: center)
// 	edge((1, 1), (1, -2), [$e$], label-side: center)
// 	edge((-1, 1), (1, 1), [$d$], label-side: center)
// 	edge((-1, 1), (-1, -2), [$a$], label-side: center)
// 	edge((-1, -2), (1, -2), [$b$], label-side: center)
// 	edge((-1, 1), (3, 4), [$h$], label-side: center)
// 	edge((1, -2), (3, 4), [$f$], label-side: center)
// 	edge((-1, 1), (1, -2), [$c$], label-side: center)
// 	edge((-2, -1), (0, -1), "--")
// 	edge((0, -1), (0, -3), "--")
// 	edge((0, 0), (0, -1), "--")
// 	edge((0, 0), (1, 2), "--")
// 	edge((0, 0), (2, 2), "--", bend: 34deg)
// 	edge((1, 2), (2, 2), "--")
// 	edge((0, 3), (1, 2), "--")
// 	edge((2, 2), (3, 1), "--")
// }))]]
// ,
// [
// #scale(85%)[ #align(center, diagram({
// 	node((-1, -1), [$bullet$])
// 	node((-1, 1), [$bullet$])
// 	node((0, 1), [$bullet$])
// 	node((-2, 2), [$star$])
// 	node((-2, -2), [$bullet$])
// 	edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
// 	edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
// 	edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
// 	edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
// 	edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -36deg)
// 	edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
// 	edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
// 	edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
// 	edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 18deg)
// 	edge((-2, 2), (-2, -2), stroke: circ1col, bend: -8deg)
// 	edge((-2, -2), (-1, -1), "-@-", stroke: circ2col)
// 	edge((-1, -1), (-1, 1), stroke: circ2col, bend: -18deg)
// 	edge((-2, 2), (-1, 1), stroke: circ2col, bend: 18deg)
// 	edge((-2, 2), (-2, -2), stroke: circ2col, bend: -34deg)
// 	edge((-1, -1), (0, 1), "-@-", stroke: circ3col)
// 	edge((-1, 1), (-1, -1), stroke: circ3col, bend: -18deg)
// 	edge((-2, 2), (0, 1), stroke: circ3col, bend: -44deg)
// 	edge((-2, 2), (-1, 1), stroke: circ3col, bend: -18deg)
// 	edge((-2, 2), (-1, 1), stroke: circ4col, bend: -36deg)
// 	edge((-1, 1), (0, 1), "-@-", stroke: circ4col)
// 	edge((-2, 2), (0, 1), stroke: circ4col, bend: -26deg)
// }))]
// ]
// ,
// // #colbreak()
// text(size:22pt,[Dual graph with
//   - a spanning tree in undulating lines ($B$)
//   - colored edges indicate a fundamental cycle
//     - the dotted colored edge is the external element
// ])
// )]

= The Algebra of it 

// == When is a shark placement 
// $G(cal(R)_s (I_cal(M^*(G))))$ are our #shark solutions that can't split into smaller #shark solutions.
// #todo[slide giving statement for problem for sharks, give example]

== Matroidal Ideals
- The Stanley-Reisner ideal of $cal(M)$ is $I_cal(M)=(c in cal(C)(cal(M))) subset k[cal(E)(cal(M))]$#mypause
  - Also called  C-matroidal ideal or simply *matroidal ideal*.#mypause
- $"height"(I_cal(M))="rank"(cal(M^*))="corank"(cal(M))=|cal(E)(cal(M))|-"rank"(cal(M))$

#pagebreak()

#block(breakable:false)[
Example: 
#grid(rows:(auto), columns:(auto,auto), gutter:50pt,
 scale(110%)[#align(center, diagram({
 	node((0, 3), [$colbf(circ1col,emptyset)$])
 	node((-1, 2), [$colbf(circ1col,a)$])
 	node((0, 2), [$colbf(circ1col,b)$])
 	node((1, 2), [$colbf(circ1col,c)$])
 	node((-1, 1), [$colbf(circ1col,a b)$])
 	node((0, 1), [$ colbf(circ1col,a c)$])
 	node((1, 1), [$colbf(circ2col,b c)$])
 	node((0, 0), [$a b c$])
 	edge((-1, 2), (0, 3))
 	edge((-1, 2), (-1, 1))
 	edge((0, 3), (0, 2))
 	edge((0, 3), (1, 2))
 	edge((-1, 2), (0, 1))
 	edge((0, 2), (-1, 1))
 	edge((0, 2), (0, 1))
 	edge((1, 2), (1, 1))
 	edge((1, 1), (0, 2))
 	edge((1, 2), (0, 1))
 	edge((-1, 1), (0, 0))
 	edge((0, 1), (0, 0))
 	edge((1, 1), (0, 0))
 }))]
 ,
 [ #mypause
   - $cal(B)={a b, a c}, cal(C)={b c}$
   - $I_cal(M) = (b c) subset bb(k)[a, b, c]$#mypause
   - $"rank"(cal(M)) = 2$
   - $"corank"(cal(M))=1$
 ]
 )
 ]

== Symbolic powers
#block[ #set text(size:23pt)
- For square-free monomial ideals, $I^((ell))=inter.big_(frak(p) in "Ass"(I)) frak(p)^ell$#mypause
  - $ell$-th symbolic power is all polynomials that vanish at every $frak(p)$ to order $ell$.#mypause
- Example: $cal(C)(cal(M))={a b, a c, b c, a d, b d, c d}$#mypause

#h(20pt)$#sym.triangle.filled.r.small I_cal(M)&=(a b, a c, b c, a d, b d, c d) \ 
        &= (b,c,d) inter (a, c,d) inter (a,b,d) inter (a,b,c)$#mypause

- Associated primes of C-matroidal ideal correspond to co-bases#mypause
   #h(20pt)$#sym.triangle.filled.r.small I_(cal(M))^((2))& =(b,c,d)^2 inter (a, c,d)^2 inter (a,b,d)^2 inter (a,b,c)^2 \
  &=(underbrace(a b c\, a b d\, a c d\, b c d, G("SFP"_2(I)) ), a^2 b^2, a^2 c^2, a^2 d^2, b^2 d^2, c^2 d^2)$
]

#pagebreak()
== Symbolic Powers of Matroidal Ideals
#theorem("G(SFP(I)) correspond to elongations")[#set text(size:22pt)
  $G("SFP"_ell (I_cal(M)))=G("SFP" (I_(cal(M))^((ell))))= cal(C)(cal(M)^((ell-1)))$ 
  #cite(<Mantero2026>)
]#mypause
  - $ell$-th symbolic power is all polynomials that vanish at every $frak(p) in "Ass"$ to order $ell$.#mypause
    - Associated primes of C-matroidal ideal correspond to co-basis#mypause
  - the $ell$th *elongation* of $cal(M)$, $cal(M)^((ell))$, has as dependent sets the subsets of $cal(E)$ that intersect every co-basis at least $ell+1$ many times.#mypause
    - The dependent sets of $cal(M)^((ell))$ consists of $C_1 union C_2 union ... union C_(ell+1)$  where  each $C_i$ is a circuit and we add at least an edge every time we union on another circuit. Call such a sequence of circuits a *C-sequence*.

== RG-Sequences
#block(breakable:false,[
#definition("RG-sequence")[
  For any $m in G("SFP"_ell (I))$,  a C-sequence $#ul[c]$ such that $lcm(#ul[c])=m$ and any $#ul[d] subset #ul[c]$, $lcm(#ul[d]) in G("SFP"_(|#ul[d]|)(I))$, we dub $#ul[c]$ an *RG-sequence* 👑
]#mypause
#v(-30pt)#scale(80%,align(center, diagram({
	node((0, 0), [$(a ,b )$])
	node((-1, -1), [$ G("SFP"_3 (I_cal(M))) in.rev lcm $])
	node((-1, 0), [$ G("SFP"_2 (I_cal(M))) in.rev lcm$])
	node((-1, 1), [$ G(I_cal(M)) in.rev$])
	node((1, -1), [$(a ,b ,c )$ -- RG-Seq.])
	node((1, 0), [$(a ,c )$])
	node((2, 0), [$(b ,c )$])
	node((0, 1), [$a $])
	node((1, 1), [$b $])
	node((2, 1), [$c $])
	edge((0, 1), (1, 0))
	edge((0, 1), (0, 0))
	edge((0, 0), (1, 1))
	edge((0, 0), (1, -1))
	edge((1, 0), (1, -1))
	edge((2, 0), (2, 1))
	edge((2, 0), (1, -1))
	edge((1, 1), (2, 0))
	edge((1, 0), (2, 1))
})))
])
#pagebreak()
Recall:#v(-40pt)
#theorem("Build From Common Basis")[#set text(size:20pt)
  Minimal solutions are the unions of fundamental circuits along a common basis. 
]#v(-10pt)#mypause
What we really proved is:#v(-10pt)

#theorem("G(SFP(I)) are Sequences of Fundamental Circuits")[#set text(size:22.06pt)
  For any $m in G("SFP"_ell (I_cal(M)))$ and any $B in cal(B)(cal(M)|_m)$, then $m=lcm(("fundCirc"_(cal(M)|_m) (B, "supp"(m) without B)))$ and $deg(m)="rank"("supp"(m))+ell$

  Conversely, for any $B in cal(B)(cal(M))$, $"fundCirc"(B,cal(E)(cal(M)) without B)$ is an RG-sequence. 
]
#pagebreak()
#block(breakable:false)[
  #block[ #set text(size:24pt)
Elements of $G("SFP"_3(I_cal(M^*(G))))$ from basis "bdhf" and #shark guarantees:
]
#v(-18pt)
#block[
  #let diagram = diagram.with(edge-stroke: 4pt, label-size:40pt)
#grid(columns:(180pt,auto,auto), rows: (auto,auto), gutter:5pt,
  grid.cell(rowspan:2)[
    #v(10pt)
    #block[#set text(size:15pt); $"fundCirc"_cal(M^*(G))(b d h f, a c e g)$]
    #v(-20pt)
    #scale(75%,reflow:true)[ 
      #align(right, diagram(edge-stroke:2.5pt, {
       node((-1, -1), [$bullet$])
       node((-1, 1), [$bullet$])
       node((0, 1), [$bullet$])
       node((-2, 2), [$star$])
       node((-2, -2), [$bullet$])
       edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
       edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
       edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
       edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
       edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -36deg)
       edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
       edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
       edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
       edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ1col, bend: -8deg)
       edge((-2, -2), (-1, -1), "-@-", stroke: circ2col)
       edge((-1, -1), (-1, 1), stroke: circ2col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ2col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ2col, bend: -34deg)
       edge((-1, -1), (0, 1), "-@-", stroke: circ3col)
       edge((-1, 1), (-1, -1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (0, 1), stroke: circ3col, bend: -44deg)
       edge((-2, 2), (-1, 1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ4col, bend: -36deg)
       edge((-1, 1), (0, 1), "-@-", stroke: circ4col)
       edge((-2, 2), (0, 1), stroke: circ4col, bend: -26deg)
    }))]
  ],
[$#colbf(circ1col,"ab") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")=cal(E) without c$
#v(-20pt)
// #mypause
#grid(rows:(auto),columns: (auto,auto), align(horizon,$G: $), scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c$], label-side: center)
}))])],
[ #mypause
  $#colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")= cal(E) without a$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
}))]],
[ #mypause
  $#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf")=cal(E) without g$
#v(-20pt)
#scale(40%,reflow:true)[ #align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e🦈$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g$], label-side: center)
}))]],
[$#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ4col,"hgf") = cal(E) without  e$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$🏙$])
	node((-1, 1), [$🏙$])
	node((1, 1), [$🏙$])
	node((1, -1), [$🏙$])
	node((3, 3), [$🏙$])
	edge((-1, 1), (-1, -1), [$a🦈$], label-side: center)
	edge((-1, -1), (1, -1), [$b🦈$], label-side: center)
	edge((-1, 1), (1, -1),[$c🦈$], label-side: center)
	edge((-1, 1), (1, 1), [$d🦈$], label-side: center)
	edge((1, 1), (1, -1),[$e$], label-side: center)
	edge((1, -1), (3, 3), [$f🦈$], label-side: center)
	edge((-1, 1), (3, 3), [$h🦈$], label-side: center)
	edge((3, 3), (1, 1),[$g🦈$], label-side: center)
}))]],
)
]
]

#pagebreak()
#theorem("flats are intersections of hyperplanes improved")[
  Any flat $F$  is the intersection of hyperplanes, $H_1, dots, H_("corank"(F))$ with any intersection of $k$ many $H_i$ being a flat of corank $k$.
]#mypause

Sketch:
- F is a flat of $cal(M)$ of rank $ell$ if and only if $cal(E)(cal(M)) without F in G("SFP"_("rank"(M)-ell) (I_(M^∗)))$. #cite(<Mantero2026>)#mypause
- Any $m in G("SFP"_ell (I_cal(M)))$ is realizable as the lcm of an RG-sequence, $ul(c)$.#mypause
- Any $ul(d) subset ul(c)$ has $lcm(ul(d)) in G("SFP"_(|ul(d)|) (I_cal(M)))$.


= Symbolic Rees Algebra
#grid(columns:(auto,46%),
definition("Symbolic Rees Algebra")[
 $cal(R)_s (I):= R[I^((ell))t^ell: ell >= 0] subset R[t]$ 
]+mypause
,
[- Like Rees algebra but with symbolic powers.#mypause]
)
$G(cal(R)_s (I_cal(M^*(G))))$ are our indecomposable #shark solutions.#mypause
#theorem("Rees Algebra Generating Set")[
  $cal(R)_s (I_cal(M))=R["SFP"_i (I_cal(M)): 0 <= i <= "height"(I_cal(M))]$ where \ $"SFP"_i (I)= (g in G(I^((i))): g "is square free")$.
  - #cite(<Mantero2026>)#cite(<DiPasquale2024>)
]
#pagebreak()
#block()[
#theorem("Rees Algebra Generating Set")[
  $cal(R)_s (I_cal(M))=R["SFP"_i (I_cal(M)): 0 <= i <= "height"(I_cal(M))]$ where \ $"SFP"_i (I)= (g in G(I^((i))): g "is square free")$.
  - #cite(<Mantero2026>)#cite(<DiPasquale2024>)
]
Notation:
- $"MAG"_ell (I):= {g in G("SFP"_ell (I)) : g t^ell "is a Minimal Algebra Generator of " cal(R)_s (I))}$ #mypause
  // - Non-splittable #shark solutions #mypause
- $"nMAG"_ell (I):= G("SFP"_ell (I)) without "MAG"_ell (I)$
  // - Splittable #shark solutions 
]

#pagebreak()
= Minimal Algebra Generators
#grid(rows:(auto), columns:(52.9%,auto), gutter:10pt, 
theorem("Minimal Algebra Generator Checking")[
  Let $m in G("SFP"_ell (I_cal(M)))$. 

  Then $m=m_1m_2 in "nMAG"_ell (I_cal(M))$ 

  $<==>$ for some (all) RG-Seq, $#ul[c]$, with $lcm(#ul[c])=m$, has $#ul[c]=#ul[a] union.sq #ul[b]$ and $lcm(#ul[a])=m_1,lcm(#ul[b])=m_2$

  $<==> cal(M)|_m=cal(M)|_(lcm(#ul[a])) plus.o cal(M)|_lcm(#ul[b])$
],
mypause + v(-20pt)+grid(rows:(auto,auto),columns:(auto),
    scale(83%,reflow:true)[ 
      #align(right, diagram(edge-stroke:2.5pt, {
       node((-1, -1), [$bullet$])
       node((-1, 1), [$bullet$])
       node((0, 1), [$bullet$])
       node((-2, 2), [$star$])
       node((-2, -2), [$bullet$])
       edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
       edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
       edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
       edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
       edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -36deg)
       edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
       edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
       edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
       edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ1col, bend: -8deg)
       edge((-2, -2), (-1, -1), "-@-", stroke: circ2col)
       edge((-1, -1), (-1, 1), stroke: circ2col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ2col, bend: 18deg)
       edge((-2, 2), (-2, -2), stroke: circ2col, bend: -34deg)
       edge((-1, -1), (0, 1), "-@-", stroke: circ3col)
       edge((-1, 1), (-1, -1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (0, 1), stroke: circ3col, bend: -44deg)
       edge((-2, 2), (-1, 1), stroke: circ3col, bend: -18deg)
       edge((-2, 2), (-1, 1), stroke: circ4col, bend: -36deg)
       edge((-1, 1), (0, 1), "-@-", stroke: circ4col)
       edge((-2, 2), (0, 1), stroke: circ4col, bend: -26deg)
    }))]
,
[ #mypause#v(10pt)#set text(size:22.0pt)
  - $colbf(circ1col,a b) union.sq (colbf(circ4col, h g f) union colbf(circ3col, h f e d)) in "nMAG"_3 (I_cal(M))$
  - $colbf(circ1col, a b) union colbf(circ2col, b c d h) in "MAG"_2 (I_cal(M))$
]
))

== Sketch of proof: 
#titledBox([Theorem: #ul("M")inimal #ul("A")lgebra #ul("G")enerator Checking])[ #set text(size:21pt)
  $m=m_1m_2 in "nMAG"_ell (I_cal(M))$ 
  $<==>$ for some (all) RG-Seq, $#ul[c]$, with $lcm(#ul[c])=m$, has $#ul[c]=#ul[a] union.sq #ul[b]$ and $lcm(#ul[a])=m_1,lcm(#ul[b])=m_2$
  $<==> cal(M)|_m=cal(M)|_(lcm(#ul[a])) plus.o cal(M)|_lcm(#ul[b])$
]
- $m in "nMAG"$ $==>$ for some RG-seq. : by definition of RG-Sequences #mypause
- some $==>$ all: Let $m_i=lcm(underline(c_i))$ and $m=lcm(#ul[d])$. #mypause
  + Prove case $ell=2$ by repeated use of:
    - Strong Circuit Exchange Axiom (SCEA): If $C_1, C_2$ are circuits and $e in C_1 inter C_2$ then for any $f in C_2 without C_1$, there exists a circuit $C'$ such that  $f in C' subset (C_1 union C_2)without e$.#mypause
  + Induct on head, $#ul[d]^h$, of $#ul[d]=(#ul[d]^h,d_ell)$
#pagebreak()
#v(-20pt)#theorem("MAG Checking")[ #set text(size:20pt)
#v(-10pt)
  $m=m_1m_2 in "nMAG"_ell (I_cal(M))$ 
  $<==>$ for some (all) RG-Seq, $#ul[c]$, with $lcm(#ul[c])=m$, has $#ul[c]=#ul[a] union.sq #ul[b]$ and $lcm(#ul[a])=m_1,lcm(#ul[b])=m_2$
  $<==> cal(M)|_m=cal(M)|_(lcm(#ul[a])) plus.o cal(M)|_lcm(#ul[b])$
]#v(-10pt)
  3. Use lemma to give how $lcm(ul(d)^h)$ compares to $m$: #v(-15pt) #block[#set text(size:20pt); If $g=g_1g_2 in G("SFP"(I^((p_1))I^((p_2))))$ and $h=h_1h_2 in G("SFP"(I^((q_1))I^((q_2))))$ with $h | g$ and $q_1+q_2=p_1+p_2-1$ then may re-index so $h_1=g_1/r$, $p_1-1=q_1$, $p_2=q_2$, and $h_2=g_2$ for some $r in R$.]#mypause #v(-10pt)
    - gives partitions such that $underline(d_i^h)~underline(c_i)$ ($i>1$) and  $lcm(underline(d^h_1))=m_1/r$#mypause
  + Show $m_i union.sq d_ell$ ($i > 1$) and $lcm(m_1/r,d_ell)=m_1$#mypause
    - Hence $ul(d)$ partitions just as $ul(c)$ does.
#v(-10pt)
- all $==> plus.o ==> m in "nMAG"$: Use these partitions of (3) and that $cal(C)(cal(M) plus.o cal(N))=cal(C)(cal(M)) union.sq cal(C)(cal(N))$

#pagebreak()

== Another Example
#v(33pt)
#align(center,
  scale(170%,image("./paperFigures/choiceOfRGSeqs.pdf"))
)


= Applications

== Complete Intersection
#theorem("G(SFP(I)) Minimal then Complete Intersection")[
  Set $c="height"(I_cal(M))$, then for $ell<c$, $|G("SFP"_ell (I_cal(M))|=binom(c,ell)$ iff $I_cal(M)$ is complete intersection.
]
#mypause
Sketch: 
$==>$ $G("SFP"_ell (I_cal(M)))= {lcm("fundCirc"(B,F)): F in binom(cal(E) without B, ell)}$ for any/all basis, $B$, by cardinality.#mypause
- $G("SFP"_(ell+1) (I_cal(M)))={lcm("fundCirc"(B,F),"fundCirc"(B,F')) : F,F' in binom(cal(E) without B, ell) "and" |F inter F'|=ell-1}.$ #mypause Repeat to get similar form for $G("SFP"_(c-1) (I_cal(M)))$ and see has it cardinality $c$. #mypause
- Use similar combinatorial trickery to intersect down to get \ $|G(I_cal(M))|=c$ 

#pagebreak()
== Betti Numbers
#theorem("Multiplicative Betti Number Splitting")[
  If $m=m_1m_2 in "nMAG"_ell (I_cal(M)) inter G(I^((ell_1))I^((ell_2)))$ then $beta_(ell,m)(R slash I_cal(M)) = beta_(ell_1,m_1)(R slash I_cal(M))beta_(ell_2,m_2)(R slash I_cal(M))$
]
#mypause
Sketch of proof: 
+ Multi-graded resolution is supported on $G("SFP"_ell (I_cal(M)))$ #cite(<Mantero2026a>)#mypause
+ Elements in nMAG have disconnect matroids on there restrictions 
  - hence are also disconnected simplicial complexes#mypause
+ Hochster's+Künneth's formulas.

#pagebreak()
== Tower Structure
#block()[ 
  #set text(size:21.0pt)
#grid(rows: (auto), columns:(auto,auto,100pt), gutter: 10pt, 
theorem("Tower Structure [Nguyen-Mantero '26]")[
  For $I=I_cal(M)$, $G(I^((ell))) = { m_1 dots m_s 
  cases(delim: "|", m_i in G("SFP"_(c_i) (I)) "where", 1 <= c_i <= "height" I "with" sum c_i = ell,  "and" "supp"(m_1) supset dots supset "supp"(m_s)})}$
]
, 
[ #set align(horizon)
#mypause#scale(220%,reflow:true)[#sym.arrow.l]
]
,
[ 
  #v(20pt)
  This is why $cal(R)_s$ only depends on $G("SFP"_bullet (I_cal(M)))$] 
)
#mypause
#theorem("Refined Tower Structure")[#set text(size:22.5pt)
  $m in G(I^((ell))_cal(M))$ iff $m = lcm(ul(d_s))lcm(ul(d_s),ul(d_(s-1))) dots lcm(ul(d_s),ul(d_(s-1)), dots, ul(d_1))$ where each $ul(d_i)$  and $ul(d)=(ul(d_s), dots, ul(d_1))$ is an RG-sequence and $sum_(k=1)^s k|ul(d_k)|=ell$.
]#mypause
- Comes from an "alignment" lemma: If $lcm(ul(a)) | b$ then there exists $ul(c)$ such that $b=lcm(ul(a),ul(c))$ where $b in G("SFP"_ell (I_cal(M)))$ and $|(ul(a),ul(c))|=ell$ (and is an RG-sequence).

]

//= Open Problems
//
//#titledBox("Question: Family of Families Inequality")[
//  #set text(size:22.1pt)
//  Let $cal(A)$ be a finite family of sets $A_i$, each a family of $k$-many sets with $union.big_(j=1)^k A_(i,j)=E$ for some fixed $E$.
//  For which $cal(A)$ do we have for all $ell <= k/2$, 
//
//
//  $lr(|{ union.big_(j in  J) A_(i,j): A_i in cal(A), J subset binom([k],ell)}|) >= lr(|{union.big_(j in  J) A_(i,j): A_i in cal(A), J subset binom([k],k-ell)}|)$?
//]#mypause
//- When $cal(A)={"fundCirc"(B,cal(E) without B): B in cal(B)(cal(M))}$ or \ $cal(A)={ul(c): ul(c) "is an RG-sequence of maximal length"}$ we recover the top heavy conjecture.#mypause
//  - open for \~50 years, recently proved #cite(<Braden2026>)#mypause
//- From sample of \~1/2 a million, failed 14 times.
//  - Each counter example had $ell=1, k=3$. 
//
//#pagebreak()
//#titledBox("Question: Family of Families Inequality")[
//  #set text(size:22.1pt)
//  // Let $cal(A)$ be a finite family of sets $A_i$, each a family of $k$ sets with $union.big_(j=1)^k A_(i,j)=E$ for some fixed $E$.
//  // For which $cal(A)$ do we have for all $ell <= k/2$, 
//
//
//  $lr(|{ union.big_(j in  J) A_(i,j): A_i in cal(A), J subset binom([k],ell)}|) >= lr(|{union.big_(j in  J) A_(i,j): A_i in cal(A), J subset binom([k],k-ell)}|)$?
//]
//Example:
//- Set $E={0,1,2,3,4}$ and #block($cal(A):=  {\{34,23,0123\},\{23,12,04\},\{14,12,0123\}}$)#mypause
//   - LHS ($ell=1$, distinct elements) = $|{12,04,14,23,0123,34}|=6$
//   - RHS ($k-ell=2$, pairs from groups) = $|{234,01234,124,0234,123,0123,0124}|=7$
//
//#pagebreak()
//== An Algebra
//#titledBox("Question")[
//      For every matroid $cal(M)$, does there exists an algebra of the form $A:=frac(bb(k)[cal(C)(cal(M))],(frak(m)^([2]),I))$ with $"HilbFunc"_A (i) = |G("SFP"_i (I_cal(M)))|$
//      where 
//      // $k[cal(C)(cal(M))]$ is the free algebra generated on the circuits of $cal(M)$, $frak(m):= (C: C in cal(C)(cal(M)))$, and 
//      $I$ is a squarefree monomial ideal?
//]#mypause
//- Have code that creates this algebra all most all of the time #mypause
//  - Over counts by at most two on 14 matroids of over 1000 matroids tested.#mypause
//  - Code makes a lot of choices.
//
//#pagebreak()
//== Example order ideal
//#v(33pt)
//#align(center,
//  scale(170%,image("./paperFigures/choiceOfRGSeqs.pdf"))
//)
//
//== Another Example
//#align(center,scale(140%)[#image("./paperFigures/RGAlgLargeExmp.pdf")])






= Thats All Folks!
//#align(center,scale(200%)[
// #image("./Thats_all_folks.svg.webp")
//])

// = Questions?

== Bibliography
#bibliography("./algSem50min.bib")
