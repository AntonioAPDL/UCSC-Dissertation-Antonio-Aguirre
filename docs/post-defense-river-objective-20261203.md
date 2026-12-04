# Post-defense river objective revision

## Scope

This first post-defense unit addresses the committee request to make the river
chapter's primary inferential objective explicit.  It is intentionally limited
to the opening contribution statement and the interpretation of the
state-space observation channels.  The revision does not change the model,
equations, data, five-origin evaluation, numerical results, figures, tables,
appendix, bibliography, or conclusions.

The common baseline is GitHub `main` at
`b57c1d899c5ab2369742b94d678294c8dbba183e`.  A fresh Git fetch, direct remote
reference query, and GitHub API query agreed at that commit.  The author
indicated that the Overleaf synchronization step was complete.  No new source
difference was published, and no independent Overleaf compilation is claimed.

## Scientific authority and interpretation

The hydrology source remains
`AntonioAPDL/Evironmetrics----Corrected-3` at
`c0bfccaa7cec698c016626ee30187f18a56d495c`.  The revision preserves that
article's distinction among gauge observations, retrospective products,
issued ensemble members, source-specific dynamic discrepancies, and the
separate transfer state.

The revised chapter now states the inferential sequence directly:

1. the forecast target is the predictive distribution of future daily
   discharge at the USGS gauge, with emphasis on its quantiles;
2. paired historical gauge and retrospective-product values inform the common
   river-flow state and each source-specific discrepancy;
3. issued ensemble members enter the corresponding source channel through the
   discrepancy evolved to the forecast lead;
4. the future gauge channel depends on the common state and transfer term, not
   on a source-discrepancy term; and
5. Laplace--Delta variational computation supports repeated quantile-specific
   fits, while predictive synthesis is an additional procedure applied after
   those fits.

The computational wording was checked against Barata, Prado, and Sans\'o's
exDQLM article, Barata's dissertation, the current `exdqlm` article, and the
legacy `exdqlmISVB()` implementation.  The earlier ISVB procedure uses
weighted particles for the nonconjugate scale--skewness block and fixes scale
using an AL fit to facilitate convergence.  Its particle weights can
concentrate, sharply reducing effective sample size.  The chapter calls this
phenomenon *importance-weight degeneracy*, rather than *particle collapse*,
because the former is the standard importance-sampling term and the latter
could be mistaken for a particle-filter result.  Laplace--Delta removes the
stochastic importance-sampling step and approximates scale and skewness
jointly on transformed coordinates.

The revised contribution hierarchy is now explicit.  Quantile-specific
inference and forecasting for gauge discharge are the primary analysis.  The
separate fitted predictive distributions subsequently motivate a post-fit
synthesis procedure that combines their information into a nondecreasing
marginal predictive quantile function.  Synthesis is not presented as the
primary inferential target.

The discrepancy is described as a dynamic statistical component, without a
causal interpretation or a fixed-bias interpretation.  The prose distinguishes
the conditional model quantile from posterior predictive quantiles of future
gauge discharge.

## Review markup

`preamble.tex` defines one `advisorrevision` environment controlled by
`\AdvisorRevisionColortrue` or `\AdvisorRevisionColorfalse`.  The review copy
renders substantive post-defense changes in blue.  The false setting produces
the same text and pagination in black for the filing copy.  No chapter-local
literal color commands are used.

## Validation

- The fast gate passes all 71 tests and the research, editorial, advisor,
  voice/style, import, provenance, citation, label, dependency, and structure
  checks.
- The blue review build is 191 US-Letter pages, with SHA-256
  `dd6ee548d6a5269a568d75e77334fca6d2d996c4d37d32c98f23e60a089c2e9c`.
- The black comparison build is 191 US-Letter pages, with SHA-256
  `992955b7efeff3c7025de999751c5dbcebe1cc3771fce18b20092fd8b89d5fa6`.
- Extracted layout text from the blue and black builds is byte-identical.
- Both builds have zero overfull boxes and no unresolved citation, reference,
  duplicate-label, rerun, missing-file, or fatal diagnostic.  Ten pre-existing
  underfull-box notices remain.
- Physical pages 25, 31, and 32 of the blue build were rendered and inspected.
  The contribution statement, computational explanation, and post-fit
  synthesis transition are visibly blue, legible, within the established
  margins, and adjacent to the relevant unchanged material.

This validation establishes the first local editorial unit.  It does not
represent advisor acceptance, an Overleaf build, a new scientific analysis, or
institutional filing approval.
