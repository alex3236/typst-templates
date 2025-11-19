// threshold can be adjusted
#let threshold = 0%
// unique string so that you don't need to worry that other calls to metadata might interfere with this functionality
#let abc = "yfadslfkjlafjkwhtoii"

#show heading: it => {
  metadata(abc)
  context {
    let m = query(metadata.where(value: abc).before(here())).last()
    if m.location().position().y > page.height * threshold {
      pagebreak()
    }
  }
  it
}

#let parlengths = (597, 557, 560, 464, 676, 622, 241, 621, 627, 487, 234, 616, 536)

test

#for length in parlengths {
  heading("some heading")
  lorem(length)
}