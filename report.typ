#import "metadata.typ": *

#configure()

#show: lab-report.with(
  frontmatter: (
    (
      content: [
        #align(center, block(text(size: 18pt, weight: "bold")[LỜI CẢM ƠN]))

        #lorem(50)

        #lorem(100)

        #lorem(50)

        #let pvec(it) = $upright(bold(it))$

        #let vbu(it) = $bold(upright(it))$
        #set text(size: 11pt)
        #eq(
          id: "eq:cool",
          $
              & (delta S [Phi_(n,S)^h (Phi_(S,S)^h,pi),"traces"(Phi_(S,S)^h,pi),Phi_(S,S)^h,pi])/(delta Phi_(S,S)^h (eta', vbu(k))) \
            = & integral dif eta' integral_(vbu(k)')
                #mathindent($ (
                  & sum_(n=0)^(S-1) cancelto(0, (delta S[Phi_(n,S)^h, "traces", Phi_(S,S)^h, pi])/(delta Phi_(n,S)^h (eta', vbu(k)'))) (delta Phi_(n,S)^h (Phi_(S,S)^h,pi) (eta', vbu(k)'))/(delta Phi_(S,S)^h (eta, vbu(k))) \
                  + & cancelto(0, (delta S[Phi_(n,S)^h, "traces", Phi_(S,S)^h, pi])/(delta ("traces") (eta', vbu(k)'))) (delta"traces"(Phi_(S,S)^h,pi) (eta', vbu(k)'))/(delta Phi_(S,S)^h (eta, vbu(k)))
                )
                + (delta S[Phi_(n,S)^h, "traces", Phi_(S,S)^h, pi])/(delta Phi_(S,S)^h (eta, vbu(k))) $)
          $,
        )

        Equation from #link("https://arxiv.org/abs/2509.08888v2")[arXiv:2509.08888v2].

        #pagebreak()
      ],
    )
  ),
  backmatter: (
    (
      content: {
        set page(numbering: (..) => "")
        include "content/back/grading-sheet.typ"
      },
    ),
  ),
)

#include "content/front/notes.typ"
#include "content/front/front-checklists.typ"
#include "content/1/index.typ"
#include "content/2/index.typ"
#include "content/3/index.typ"
#include "content/4/index.typ"
#include "content/back/appendix.typ"

#{
  // I want the inner content to be in English
  set text(lang: "en") // this is scoped in here
  bibliography(
    "refs.bib",
    style: "ieee",
    title: context i18n(
      "references-title",
      lang: conf("lang"),
    ),
  )
}
