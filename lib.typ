#import "@preview/classicthesis:0.1.0": *
#import "@preview/cetz:0.3.4": canvas, draw

// lib.typ - Vanilla Math Environments with Improved Spacing

#let _mathblock(label, title, body) = block(
  width: 100%,
  above: 2.5em,
  below: 2.5em,
  [
    #show par: set par(first-line-indent: 0pt)
    #text(weight: "bold")[#label.] 
    #if title != none [#h(2pt) (#title)] 
    #h(8pt) #body
  ]
)

#let definition(title: none, body) = _mathblock("Definition", title, body)
#let theorem(title: none, body) = _mathblock("Theorem", title, body)
#let lemma(title: none, body) = _mathblock("Lemma", title, body)
#let proposition(title: none, body) = _mathblock("Proposition", title, body)
#let corollary(title: none, body) = _mathblock("Corollary", title, body)
#let example(title: none, body) = _mathblock("Example", title, body)

#let proof(body) = block(
  width: 100%,
  above: 1.5em,
  below: 2.5em,
  [
    #show par: set par(first-line-indent: 0pt)
    #text(style: "italic")[Proof.] #h(8pt) #body #h(1fr) $square$
  ]
)

#let check_point(question) = block(
  width: 100%,
  above: 2em,
  below: 2em,
  [
    #show par: set par(first-line-indent: 0pt)
    #text(weight: "bold", fill: blue.darken(20%))[Check Point:] #h(4pt) #question
    #v(16em) // Large space for student work
    #line(length: 100%, stroke: 0.2pt + gray)
  ]
)

#let hint_box(body) = block(
  width: 100%,
  above: 2em,
  below: 2em,
  [
    #show par: set par(first-line-indent: 0pt)
    #text(style: "italic")[Hint:] #h(4pt) #body
  ]
)

#let solution_box(body) = block(
  width: 100%,
  above: 1.5em,
  below: 2em,
  [
    #show par: set par(first-line-indent: 0pt)
    #body
  ]
)
