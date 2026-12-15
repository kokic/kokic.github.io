#let html-or-body(render, body, fallback: body => body) = context {
  if "target" in dictionary(std) and std.target() == "html" {
    render(body)
  } else {
    fallback(body)
  }
}

#let tag(name, fallback) = (body, ..attrs) => html-or-body(
  content => dictionary(std.html).at(name)(..attrs, content),
  body,
  fallback: content => fallback(content, attrs.named()),
)

#let a = tag("a", (body, attrs) => {
  if "href" in attrs { link(attrs.href, underline(body)) } else { body }
})

#let div = tag("div", (body, _) => block(body))
#let em = tag("em", (body, _) => emph(body))

#let header = tag("header", (body, _) => {
  block(sticky: true, text(size: 1.5em, weight: "bold", body))
})

#let li = tag("li", (body, _) => list.item(body))
#let p = tag("p", (body, _) => par(body))
#let ul = tag("ul", (body, _) => block(body))
#let span = tag("span", (body, _) => body)
