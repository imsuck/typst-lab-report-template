#let cancelto(
  to,
  body,
  fill: black,
  stroke: 0.04em,
  head-size: 0.35em,
  label-offset: (0.25em, -0.25em),
  label-gap: 0.1em,
  label-scale: 0.7,
  block: true,
  extra-pad: true,
) = context {
  let body-eq = math.equation(block: block, numbering: none, body)
  let body-size = measure(body-eq)

  // Label
  let label = text(size: label-scale * 1em, to)
  let label-size = measure(label)

  // Label center relative to body's center + horizon
  let ox = label-offset.at(0).to-absolute()
  let oy = label-offset.at(1).to-absolute()
  let lx = body-size.width / 2 + ox + label-size.width / 2
  let ly = -body-size.height / 2 + oy - label-size.height / 2

  // Direction from body center to label center
  let dist-pt = calc.sqrt(lx.pt() * lx.pt() + ly.pt() * ly.pt())
  let dist = dist-pt * 1pt
  let ux = if dist-pt > 1e-6 { lx.pt() / dist-pt } else { 1.0 }
  let uy = if dist-pt > 1e-6 { ly.pt() / dist-pt } else { 0.0 }
  let angle = calc.atan2(lx.pt(), ly.pt())

  // Stop arrow tip at label-gap before the label's bounding box
  let gap-abs = label-gap.to-absolute()
  let bx = label-size.width / 2 + gap-abs
  let by = label-size.height / 2 + gap-abs
  let tx = if calc.abs(ux) > 1e-6 { bx / calc.abs(ux) } else { 1e9 * 1pt }
  let ty = if calc.abs(uy) > 1e-6 { by / calc.abs(uy) } else { 1e9 * 1pt }
  let t-edge = calc.min(tx, ty)

  let r-tip = calc.max(0pt, dist - t-edge)
  let len = 2 * r-tip

  // Arrowhead geometry
  let hl = head-size.to-absolute()
  let hw = hl * 0.35

  // Merge arrow and its head
  let arrow = rotate(
    angle,
    box(width: len, height: 2 * hw, {
      place(left + horizon, line(
        length: calc.max(0pt, len - hl * 0.5),
        stroke: stroke,
      ))
      place(right + horizon, polygon(
        fill: fill,
        (0em, 0em),
        (0em, 2 * hw),
        (hl, hw),
      ))
    }),
  )

  let pad = if extra-pad {
    (
      top: calc.max(0pt, -ly + label-size.height / 2 - body-size.height / 2),
    )
  } else {
    0pt
  }

  (
    h(0em, weak: true)
      + box(inset: pad, {
        body-eq
        place(center + horizon, arrow)
        place(center + horizon, dx: lx, dy: ly, label)
      })
  )
}
#let mathindent(it) = block(math.equation(block: true, numbering: none, it))