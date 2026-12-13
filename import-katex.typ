#let dist = "https://cdn.jsdelivr.net/npm/katex@0.17.0/dist/"

#html.link(
  rel: "stylesheet",
  href: dist + "katex.min.css",
  integrity: "sha384-vlBdW0r3AcZO/HboRPznQNowvexd3fY8qHOWkBi5q7KGgqJ+F48+DceybYmrVbmB",
  crossorigin: "anonymous",
)
#html.script(
  defer: true,
  src: dist + "katex.min.js",
  integrity: "sha384-AtrdNsnxl/75rvBneBVH7DtOvCxSVahR2zWqle1coBKd8DEmLoviqNeJSx64gNAs",
  crossorigin: "anonymous",
)
#html.script(
  defer: true,
  src: dist + "contrib/auto-render.min.js",
  integrity: "sha384-bjyGPfbij8/NDKJhSGZNP/khQVgtHUE5exjm4Ydllo42FwIgYsdLO2lXGmRBf5Mz",
  crossorigin: "anonymous",
)
#html.script(
  src: dist + "contrib/copy-tex.min.js",
  integrity: "sha384-Pe2JWbaShhSRT0SESJ9XLPeAsi4yrNi7r/CiH0Coq7giBjK5a6Ae7XcybE8rNlQP",
  crossorigin: "anonymous",
)
#html.script("\n" + ```js
  document.addEventListener("DOMContentLoaded", function () {
    renderMathInElement(document.body, {
      delimiters: [
        { left: "$$", right: "$$", display: true },
        { left: "$", right: "$", display: false },
        { left: "\\(", right: "\\)", display: false },
        { left: "\\[", right: "\\]", display: true },
      ],
      trust: true,
      strict: false,
      throwOnError: false,
      minRuleThickness: 0.05,
    });
  });
```.text + "\n")
