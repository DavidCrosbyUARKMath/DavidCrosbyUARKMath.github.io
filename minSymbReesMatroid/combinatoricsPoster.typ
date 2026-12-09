#import "@preview/scaffolder:0.2.1": scaffolding
#import "@preview/peace-of-posters:0.6.0" as pop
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

#set page(background: scaffolding(), "a0", margin: 1cm,flipped: true)
#pop.set-poster-layout(pop.layout-a0)
#let uarkTheme = (
    "body-box-args": (
        inset: 0.6em,
        width: 100%,
    ),
    "body-text-args": (:),
    "heading-box-args": (
        inset: 0.6em,
        width: 100%,
        fill: razRed,
        stroke: razRed,
    ),
    "heading-text-args": (
        fill: white,
    ),
)
#pop.set-theme(uarkTheme)
#set text(size: pop.layout-a0.at("body-size"))
#let box-spacing = 1.2em
#set columns(gutter: box-spacing)
#set block(spacing: box-spacing)
#pop.update-poster-layout(spacing: box-spacing)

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

#pop.title-box(
  [How to meet every spanning tree $ell$ times and the symbolic Rees algebra of matroidal ideals #v(-170pt)],
  authors: "David Crosby (University of Arkansas)",
  // keywords: "Matroids, Symbolic Rees algebra, Symbolic algebra, Graphs",
)
#v(-28pt)
#grid( columns: (24.99%,25.6%,24.99%,auto), gutter: 0.3%, [
  #pop.column-box(heading: "1. Problem Statement")[
    Given a graph, $G$, and a number, $ell$, how do we pick a minimal set of edges, $D$, that intersect any spanning tree, $T$, of $G$ at least $ell$-many times? i.e. $|D inter E(T) | >= ell$
    - Minimal here means for any $d in D$, there exists a spanning tree, $T$, such that  $|D without {d} inter E(T)| < ell$.
  ]
//   #pop.column-box(heading: "Gamified version")[
// + Pair up and agree on a graph, who will be #shark, who will be #camel, and some $ell$. Privately, #camel chooses a spanning tree and #shark picks some edges to lurk on.
// + Both players reveal their choices. The #shark win if they catch $ell$ many #camel. 
// - How can we "minimally" guarantee that  #shark wins no matter which spanning tree  #camel picks? 
//   - $G("SFP"(I_(cal(M^*)(G))^((ell))))$ 
// - What solutions aren't disjoint unions of smaller solutions?
//   - Minimal algebra generators of $cal(R)_s (I_cal(M^*(G)))$
//   ]
  #pop.column-box(heading: "2. Naïve Solution")[ 
#grid(columns:(62%,auto),rows:(auto,auto), gutter:1%, [
1. Dualize the graph.
  + Place a vertex in each hollow region. 
  + Connect dual vertices if there is an edge separating the regions.
  - Note any vertex of $G$ is surrounded by a dual cycle.
// #todo[put check next to]
2. Select the edges crossed by $ell$ cycles of the dual graph.

Right:  A graph, $G$, in solid lines, its dual, $G^*$ in dotted. $star$ is one vertex. Colored are three cycles of the dual graphs with #emoji.axe placed on crossed edges. This will always meet any spanning tree at least $3$ times. A spanning tree is labeled with #emoji.tree.

],
[
#v(2%)
#scale(54%,reflow:true)[ #align(right, diagram( edge-stroke:2pt, {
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
	edge((3, 4), (1, 1), [$g std.emoji.axe std.emoji.tree$], label-side: center)
	edge((1, 1), (1, -2), [$e std.emoji.axe$], label-side: center)
	edge((-1, 1), (1, 1), [$d std.emoji.axe std.emoji.tree$], label-side: center)
	edge((-1, 1), (-1, -2), [$a std.emoji.axe std.emoji.tree$], label-side: center)
	edge((-1, -2), (1, -2), [$b std.emoji.axe$], label-side: center)
	edge((-1, 1), (3, 4), [$h std.emoji.axe$], label-side: center)
	edge((1, -2), (3, 4), [$f std.emoji.tree$], label-side: center)
	edge((-1, 1), (1, -2), [$c std.emoji.axe$], label-side: center)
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
}))
]
*Problem:* Only planar graphs have dual graphs. 

*Solution:* Matroids!
],
[
],
[
],
)
]
#pop.column-box(heading: "3. Definition of Matroid")[
    A *matroid*, $cal(M)$, can be defined by a ground/edge set $cal(E)$ and a set of *circuits*, $cal(C) subset cal(P)(cal(E))$ or *bases*, $cal(B) subset cal(P)(cal(E))$.  Matroids generalize (in)dependence relations.   Circuits generalize cycles on a graph.  Bases generalize basis of vector spaces.

#grid(columns:(55.8%,auto), rows:(auto), gutter:10pt,
[#v(-10pt)#pop.column-box(heading: "Circuit Axioms")[
  #v(-10pt)#text(size:25.5pt)[
    + $emptyset in.not cal(C)$ -- no  empty circuits 
    + if $C_1,C_2 in cal(C)$ and $C_1 subset.eq C_2$ then $C_1=C_2$, 
      - no circuit  may be a subset of another
    + if $C_1,C_2 in cal(C)$ and $e in C_1 inter C_2$ then there exists  $C_3 in cal(C)$ with $C_3 subset.eq  (C_1 union C_2) without {e}$.
      - called the circuit exchange axiom
  ]
]], 
  [#v(-40pt)Example: 
  #v(-20pt)
  #scale(150%,reflow:true)[#box(baseline: (at: bottom, shift: 45%), diagram({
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
}))] #h(10pt) #box(baseline: (at: bottom, shift: 45%))[ #set text(size:32pt)
      #v(-40pt)
      - $cal(C)={colbf(circ1col,a b  c), colbf(circ3col,a b d e), colbf(circ2col,c d e)}$
      - $colbf(circ3col,a b d e) subset (colbf(circ1col,a b c) union colbf(circ2col,c d e) ) without c$
    ] ])
]
]
,[

  #pop.column-box(heading: "4. Example Matroid")[
    
#grid(columns:(auto,auto), gutter:1pt,
v(0pt)+scale(108%,reflow:true)[#align(center, diagram({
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
[ #set text(size:29pt)
  - #colbf(circ2col,"Bases") -- ${a b, a c}$
    - $"rank"(cal(M))=$ size of any (all) basis
    - facets as a simplicial complex
  - #colbf(circ1col,"Independent") -- ${emptyset, a, b, c, a b, a c}$
    - subsets of #colbf(circ2col,"Bases")
  - #colbf(circ3col,"Circuits") -- ${b c}$
    - minimal non-faces as a simplicial complex
    - generators of Stanley-Reisner ideal of $cal(M)$
    - girth is size of smallest circuit
  - #colbf(circ4col,"Dependent") -- ${b c, a b c}$
    - supersets of #colbf(circ3col,"Circuits") 
])
  ]
  #pop.column-box(heading: "5. Dual of a Matroid")[
  $cal(M)^*$ is the dual of $cal(M)$ iff $cal(B)(cal(M)^*)={cal(E) without B : B in cal(B)(cal(M))}$
#v(-20pt)
*Fact*: the circuits of the dual matroid (co-circuits) are the minimal subsets of $cal(E)$ that intersect every basis at least once. 
  ]
  #pop.column-box(heading:"6. Yet Another Naïve Solution")[
1. Dualize the #strike(stroke:3pt+razRed)[graph] matroid. 
  - Cycles of the graph become circuits of a matroid.
// #todo[put check next to]
2. Select the edges crossed by $ell$ #strike(stroke:3pt+razRed)[cycles] circuits of the dual #strike(stroke:3pt + razRed)[graph] matroid.
#v(-30pt)
*Problem*: Doesn't give minimal solutions 😢
#v(-20pt)
Solution: *Elongations*!
  ]
  #pop.column-box(heading:"7. Elongation")[
#block(breakable:false)[
#v(-25pt)
#grid(rows:(auto), columns:(auto,auto,auto),
 scale(95%)[#align(center, diagram({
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
 #scale(320%,reflow:true)[ $xarrow(ell=1)$]
]
 ,
 scale(95%)[#align(center, diagram({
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
#v(-45pt)
Tack onto independent sets all subsets $ell$ away.
- #colbf(circ1col,"independent"), #colbf(circ2col,"circuits")
- Note: The second to last elongation has a single circuit 

#v(-20pt)
  *Fact*: $ell$th *elongation* of $cal(M)$, $cal(M)^((ell))$, has as dependent sets the subsets of $cal(E)$ that intersect every co-basis at least $ell+1$ many times.
 ]

  ]


], [
  #pop.column-box(heading: "8. Sequences of Circuits")[
  The dependent sets of $cal(M)^((ell))$ consists of $C_1 union C_2 union ... union C_(ell+1)$  where each $C_i$ is a circuit and we add at least an edge every time we union on another circuit. Call such a sequence of circuits a *C-sequence*.
  #cite(<Mantero2026>)
]

  #pop.column-box(heading: "9. Fundamental Circuit")[
  *Fundamental Circuit*: For any basis $B$ and any external element, $e in cal(E) without B$, there exists a unique circuit $C$ such that $e in C$ and $C subset B union e$.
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
[#v(-20pt)On Left: 
  #v(-25pt)
  - $underbrace(a)underbrace(c)underbrace(d)$ is a spanning tree/basis. 
  - Fundamental circuits $#colbf(circ1col,"abc") subset a c d union b$ and $#colbf(circ2col,"cde") subset a c d union e$. 
  - External elements have $bullet$. 
  - Notation: $(#colbf(circ1col,"abc"),#colbf(circ2col,"cde"))="fundCirc"(underbrace(a)underbrace(c)underbrace(d),#colbf(circ1col,"b")#colbf(circ2col,"e"))$
    - Call an *F-sequence*
]
)
  ]
  #pop.column-box(heading: "10. Minimal Solutions")[
  Minimal solutions are the unions of fundamental circuits along a common cobasis #cite(supplement: "submitted",<crosby26>).

#v(-15pt)
Ex: Minimal solution for $ell=3$ from co-basis "bdhf":
#v(-20pt)
#grid(columns:(auto,auto,auto), rows: (auto,auto), gutter:5pt,
  grid.cell(rowspan:2)[
    #scale(85%,reflow:true)[ #align(left, diagram({
       node((-1, -1), [$bullet$])
       node((-1, 1), [$bullet$])
       node((0, 1), [$bullet$])
       node((-2, 2), [$star$])
       node((-2, -2), [$bullet$])
       edge((-2, -2), (-1, -1), [$c$], label-side: center, bend: 28deg)
       edge((-1, -1), (-1, 1), [$d$], label-side: center, "~")
       edge((-1, 1), (0, 1), [$g$], label-side: center, bend: 28deg)
       edge((-1, -1), (0, 1), [$e$], label-side: center, bend: 18deg)
       edge((-2, -2), (-2, 2), [$a$], label-side: center, bend: -16deg)
       edge((-2, 2), (-1, 1), [$h$], label-side: center, "~")
       edge((-2, 2), (0, 1), [$f$], label-side: center, "~", bend: -62deg)
       edge((-2, -2), (-2, 2), [$b$], label-side: center, "~", bend: 20deg)
       edge((-2, 2), (-2, -2), "-@-", stroke: circ1col, bend: 5deg)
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
[ $#colbf(circ1col,"ab") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$bullet$])
	node((-1, 1), [$bullet$])
	node((1, 1), [$bullet$])
	node((1, -1), [$bullet$])
	node((3, 3), [$bullet$])
	edge((3, 3), (1, 1),[$g std.emoji.axe $], label-side: center)
	edge((1, 1), (1, -1),[$e std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, 1), [$d std.emoji.axe $], label-side: center)
	edge((-1, 1), (-1, -1), [$a std.emoji.axe $], label-side: center)
	edge((-1, -1), (1, -1), [$b std.emoji.axe $], label-side: center)
	edge((-1, 1), (3, 3), [$h std.emoji.axe $], label-side: center)
	edge((1, -1), (3, 3), [$f std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, -1),[$c$], label-side: center)
}))]],
[
  $#colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf") union #colbf(circ4col,"fgh")$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$bullet$])
	node((-1, 1), [$bullet$])
	node((1, 1), [$bullet$])
	node((1, -1), [$bullet$])
	node((3, 3), [$bullet$])
	edge((-1, 1), (-1, -1), [$a$], label-side: center)
	edge((-1, -1), (1, -1), [$b std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, -1),[$c std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, 1), [$d std.emoji.axe $], label-side: center)
	edge((1, 1), (1, -1),[$e std.emoji.axe $], label-side: center)
	edge((1, -1), (3, 3), [$f std.emoji.axe $], label-side: center)
	edge((-1, 1), (3, 3), [$h std.emoji.axe $], label-side: center)
	edge((3, 3), (1, 1),[$g std.emoji.axe $], label-side: center)
}))]],
[ 
  $#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ3col,"dehf")$
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1, -1), [$bullet$])
	node((-1, 1), [$bullet$])
	node((1, 1), [$bullet$])
	node((1, -1), [$bullet$])
	node((3, 3), [$bullet$])
	edge((-1, 1), (-1, -1), [$a std.emoji.axe $], label-side: center)
	edge((-1, -1), (1, -1), [$b std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, -1),[$c std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, 1), [$d std.emoji.axe $], label-side: center)
	edge((1, 1), (1, -1),[$e std.emoji.axe $], label-side: center)
	edge((1, -1), (3, 3), [$f std.emoji.axe $], label-side: center)
	edge((-1, 1), (3, 3), [$h std.emoji.axe $], label-side: center)
	edge((3, 3), (1, 1),[$g$], label-side: center)
}))]],
[#h(20pt) $#colbf(circ1col,"ab") union #colbf(circ2col,"bcdh") union #colbf(circ4col,"hgf") $
#v(-20pt)
#scale(40%,reflow:true)[#align(left, diagram({
	node((-1 , -1) , [$bullet$])
	node((-1 , 1)  , [$bullet$])
	node((1  , 1)  , [$bullet$])
	node((1  , -1) , [$bullet$])
	node((3  , 3)  , [$bullet$])
	edge((-1, 1), (-1, -1), [$a std.emoji.axe $], label-side: center)
	edge((-1, -1), (1, -1), [$b std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, -1),[$c std.emoji.axe $], label-side: center)
	edge((-1, 1), (1, 1), [$d std.emoji.axe $], label-side: center)
	edge((1, 1), (1, -1),[$e$], label-side: center)
	edge((1, -1), (3, 3), [$f std.emoji.axe $], label-side: center)
	edge((-1, 1), (3, 3), [$h std.emoji.axe $], label-side: center)
	edge((3, 3), (1, 1),[$g std.emoji.axe $], label-side: center)
}))]],
)
  ]
  #pop.column-box(heading: "11. Corollary on Flats")[
  Any flat $F$  is the intersection of hyperplanes, $H_1, dots, H_("corank"(F))$ with any intersection of $k$ many $H_i$ being a flat of corank $k$. $"corank"(F)=|cal(E)|-"rank"(F)$.
    - $F$ is a flat iff $"rank"(cal(M|_(F union e)))>"rank"(cal(M|_(F)))$ for all $e in.not F$.
    - $H$ is a hyperplane iff $cal(E) without H in cal(C)(cal(M^*))$.
  ]
],
[
  #pop.column-box(heading: "12. Algebra")[
    Set $R= bb(k)[x_C : C in cal(C)]$ for some field $bb(k)$.
    - $I_cal(M) = (x_C : C in cal(C)) = { sum_(C in cal(C)) r_C x_C: forall r_C in R}$
      - The Stanley-Reisner ideal of a matroid 
      - Call C-matroidal ideal
  ]
  #pop.column-box(heading: "13. Symbolic Power Correspondence")[
  $G("SFP"_ell (I_cal(M)))=G("SFP" (I_(cal(M))^((ell))))= cal(C)(cal(M)^((ell-1)))$ #cite(<Mantero2026>)
  - $G(I)$ is the unique generating set for an ideal generated by monomials.
  - $"SFP"_i (I)=(g: g in G(I^((i))) "and g is square-free")$
  - $I^((ell))$ is the $ell$th symbolic power $I$. For monomial ideals is all polynomials that vanish at every associated prime to order $ell$.
    - Associated primes of C-matroidal ideals correspond to co-bases. Now look back to (7.).
  ]
  #pop.column-box(heading: "14.  Symbolic Rees Algebra")[
    $cal(R)_s (I):= R[I^((ell))t^ell: ell >= 0] subset R[t]$ 
    - $cal(R)_s (I_cal(M))=R["SFP"_i (I_cal(M)): 0 <= i <= "height"(I_cal(M))]$ #cite(<Mantero2026>)#cite(<DiPasquale2024>)
      - $"MAG"_ell (I):= {g in G("SFP"_ell (I)) : g t^ell "is a Minimal Algebra Generator of " cal(R)_s (I))}$
      - $"nMAG"_ell (I):= G("SFP"_ell (I)) without "MAG"_ell (I)$
         - Minimal solutions that are disjoint unions of smaller minimal solutions.
  ]
  #pop.column-box(heading: "15. Minimal Algebra Generators")[
#grid(rows:(auto), columns:(53.1%,auto), gutter:20pt, 
pop.column-box(heading: "MAG Checking")[ 
  Let $m in G("SFP"_ell (I_cal(M)))$. 
  Then $m=m_1m_2 in "nMAG"_ell (I_cal(M))$ 

  #v(-20pt)
  $<==>$ for some (all) F-seq, $#ul[c]$, with $lcm(#ul[c])=m$, has $#ul[c]=#ul[a] union.sq #ul[b]$ and $lcm(#ul[a])=m_1,lcm(#ul[b])=m_2$
  #v(-20pt)
  $<==> cal(M)|_m=cal(M)|_(lcm(#ul[a])) plus.o cal(M)|_lcm(#ul[b])$
],
v(-20pt)+grid(rows:(auto,auto),columns:(auto),
    scale(65%,reflow:true)[ 
      #align(center, diagram(edge-stroke:2.5pt, {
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
[ #v(10pt)#set text(size:30.0pt)
  - $colbf(circ1col,a b) union.sq (colbf(circ4col, h g f) union colbf(circ3col, h f e d)) in "nMAG"_3 (I_cal(M))$
  - $colbf(circ1col, a b) union colbf(circ2col, b c d h) in "MAG"_2 (I_cal(M))$
]
))
  ]
])

#v(-45pt)
#pop.bottom-box()[
  #set text(size:25pt)
  #set par(leading: 0.25em, spacing: 0.45em)
  #v(-5pt)
  #bibliography("./algSem50min.bib")
]
