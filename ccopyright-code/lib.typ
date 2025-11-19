#let project(
  title: "软件名称 V1.0",
  line-spacing: 9.5pt,
  font-size: 10pt,
  top-edge: 5.6pt,
  font-family: ("Courier New", "SimSun"),
  stroke-padding: 5%,
  secondary-color: rgb("#555"),
  line-count: 50,
  body,
) = {
  set document(title: title)

  set page(
    numbering: "1",
    margin: (
      top: 2cm,
      bottom: 1cm,
      left: 2cm,
      right: 2cm,
    ),

    background: context {
      place(
        dx: 50% - measure(box(text(title))).width / 2,
        dy: 1cm,
        text(title),
      )

      place(
        dx: stroke-padding,
        dy: 1.4cm,
        line(
          length: 100% - stroke-padding * 2,
          stroke: 0.3pt,
        ),
      )

      place(
        dx: 1.1cm,
        dy: 2cm,
        stack(
          spacing: line-spacing,
          ..range(1, line-count + 1).map(n => text(str(n), fill: secondary-color)),
        ),
      )

      place(
        dx: 1.75cm,
        dy: 1.8cm,
        line(
          angle: 90deg,
          length: 90%,
          stroke: (
            paint: secondary-color,
            thickness: 0.3pt,
          ),
        ),
      )
    },
  )

  set par(
    leading: line-spacing,
    spacing: line-spacing,
  )

  set text(
    font: font-family,
    size: font-size,
    top-edge: top-edge,
    hyphenate: false,
  )

  show raw: set text(
    font: font-family,
    size: font-size,
    top-edge: top-edge,
    hyphenate: false,
  )

  body
}
