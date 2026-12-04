# Post-defense river comparison revision

## Scope and decision

This unit implements the second river-analysis revision requested after the
defense.  It clarifies the information represented by U-T1, M-T0, and M-T1;
adds a common-scale comparison of the two gauge-based quantile syntheses at the
December 25, 2022 forecast origin; and places that comparison before the
source-inclusive exAL-M-T1 analysis.  The revised sequence is intended to
separate likelihood and quantile-synthesis behavior from the later change in
forecast information.

A nine-panel display was rejected because it would repeat the complete score
table without making the gauge-based comparison easier to read.  New model
fits were also unnecessary: the authoritative article repository contains the
saved prediction matrices, gauge history, verification record, and
representation registry needed for the requested comparison.  The retained
two-panel display therefore uses AL-U-T1 and exAL-U-T1 under common
dates, axes, observations, and interval definitions.  The existing
exAL-M-T1 figure then shows the complete source-inclusive specification for
the same origin.

## Fixed evidence

The source authority is `AntonioAPDL/Evironmetrics----Corrected-3` at commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`.  The audit checkout was clean
before and after rendering.  No fetch, checkout, fit, simulation, resampling,
or source-repository write was performed.

The deterministic renderer verifies the commit and the following SHA-256
values before reading any input:

| Input | SHA-256 |
| --- | --- |
| `artifacts/no_refit_revision/inputs/predictions/20221225__AL-U-T1.rds` | `b7de58f982ad73ec8efeeb006b311d33d17db8b940ce72f32c32821246d12798` |
| `artifacts/no_refit_revision/inputs/predictions/20221225__exAL-U-T1.rds` | `2c60deb8b6e02addb9a7fcad35cc7d119369041968b96039a73693116849d4ce` |
| `artifacts/no_refit_revision/inputs/usgs_verification.csv` | `acab96303293f2e6b396fcb49270b549df07b8290134de8bec55ff687612465c` |
| `artifacts/predictive_synthesis_figures/inputs/20221225/retros_post_adapter.csv` | `544108dc35b258df2bda49ebfbba4d979cffc1c3941ddcf8f8a0b49300f12d0e` |
| `artifacts/no_refit_revision/inputs/representations.csv` | `948d46e27c40ca00ab19e5bfdabbb15cab75d6987d336455675c7aef56a73e31` |

The renderer checks 28 forecast dates, the `log1p_cms` scale, and 2,000 values
per lead for each AL and exAL synthesis. It reports predictive means and
type-8 pointwise central 95%
intervals.  Two independent renders and the tracked output were byte
identical, with SHA-256
`171f4ddb11e6c3c891161d71b8318c81a88140371c72b1e14d4c2f492a0b1e3f`.

Reproduction from a clean checkout at the fixed commit is:

```bash
Rscript scripts/render_river_gauge_based_comparison.R \
  /path/to/Evironmetrics----Corrected-3-audit-clone \
  figures/ch03-environ/gauge_based_forecasts_2022_12_25.png
```

## Manuscript changes

- Chapter 2 now defines the nine Bayesian specifications by forecast
  information before presenting results.  U excludes the GloFAS/NWS
  discharge channels while retaining the transfer covariates; M includes the
  discharge-product channels; T1 retains the forecast-period transfer
  contribution and T0 omits it after the origin.
- Figure 2.2 compares the AL-U-T1 and exAL-U-T1 gauge-based quantile
  syntheses. Their December 2022 28-day CRPS values are 1.73376 and 1.70548.
  Figure 2.3 then presents exAL-M-T1, whose CRPS is 0.53806 at the same
  origin. The Gaussian specification remains in Tables 2.1 and B.1 but is not
  included in the selected-origin figure.
- The text states that the U-to-M-T1 comparison changes the complete
  information set.  It does not attribute the score difference to an
  individual source channel.
- Table 2.1 is grouped as U-T1, M-T0, M-T1, and external references.  A
  row-keyed comparison with the fixed source confirmed that all nine Bayesian
  rows and every numerical entry are unchanged.
- Table B.1 remains the all-origin evidence.  A short bridge explains that the
  December 2022 high-flow case is not the pooled comparison.

All new reader-facing prose, the new figure caption, and the reorganized table
obey the existing advisor-review color switch.  Both switch branches emit the
same formatting commands, so the blue and black copies have identical text
layout.  The prose uses direct statistical descriptions, first-person plural
only where authorial voice is required, and no process-oriented source
commentary.

## Validation

- `bash scripts/validate.sh --tier fast`: 71 tests passed together with the
  research, editorial, advisor, author-comment, voice/style, manuscript-import,
  provenance, dependency, citation, label, and structure controls after the
  Appendix B record was reconciled.
- Blue review PDF:
  `build/postdefense-river-comparison-blue/main.pdf`, 193 US-Letter pages,
  4,204,284 bytes, SHA-256
  `33bba0850aa405ec3a07e8378fb6fd12b279384c110e7e0949b582b31bdd2104`.
- Black comparison PDF:
  `build/postdefense-river-comparison-black/main.pdf`, 193 US-Letter pages,
  4,203,984 bytes, SHA-256
  `d78364fb8c9a4d0fb70eb8abc8a46d16c08b45944cbb435de02696ef7078cef7`.
- Extracted layout text is byte-identical between the two PDFs.  Each log has
  ten underfull notices, no overfull box, and no unresolved citation,
  reference, label, rerun, missing-file, emergency-stop, or fatal diagnostic.
- All 32 fonts are embedded and none is Type 3.  The PDF remains untagged,
  consistent with the recorded TeX Live 2018 accessibility boundary.
- Physical pages 36--41 and 146--148 of the blue proof were inspected.  The
  figure, captions, grouped table, transitions, appendix bridge, margins, and
  page breaks are legible and complete.

This unit changes exposition and one derived thesis display.  It does not
change the statistical model, fitted objects, forecasts, scores, data, or
article repository.

## Later presentation alignment

On December 3, 2026, the thesis rendering of Figure 2.2 was aligned with the
white background, title/axis treatment, and labeled flow references used by
Figure 2.3. The underlying inputs, dates, predictive summaries, observed
values, panels, and scientific interpretation did not change. The current
tracked Figure 2.2 has SHA-256
`ae17dee9e711f164a94b255224c5456094c38d5ba15bf437e66941ca7fdbf376`.
The original hash above remains the reproduction record for the display as it
was first introduced. The later styling change and its proof are recorded in
`docs/river-display-consistency-20261203.md`.
