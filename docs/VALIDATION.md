# Validation record

## 2026-12-07 RNNC acknowledgment clarification

The author-approved sentence is the only active manuscript change
relative to `a683179`. Its existing bibliography key resolves to the
published Klein et al. (2023) article. The original contribution
paragraphs, general disclosure and responsibility statement remain
unchanged. The current acknowledgment derivative hashes were
refreshed in the revision ledger and the earlier MTI polish override;
no historical baseline hash or chapter content was changed.

All 74 tests and the full fast gate passed (9 sources, 68 evidence
records, 110 cited keys, 209 active labels). Both blue and isolated
black proofs have 208 US-Letter pages, identical extracted text,
11 underfull notices, no overfull boxes, no missing characters,
unresolved references/citations or blocking TeX diagnostics, 34
embedded fonts and no Type 3 fonts. Page xiii was rendered and
inspected; the new sentence is blue. Both proofs are untagged.

- Blue proof: `build/postdefense-rnnc-acknowledgment-blue/main.pdf`
  (SHA-256 `47af37f85040843882f2150008a6ed1db9d21556becfa18ffa8e9589e16230af`).
- Black proof: `build/postdefense-rnnc-acknowledgment-black-source/build-final/main.pdf`
  (SHA-256 `a9dacf671a5e48e4e8b7fdc9e8c3707d8d78ab2e95cf7c5fc4ff2b7e3cec02c2`).

## 2026-12-07 completed K73 pointwise forecast uncertainty

The completed replay source is commit
`db2bfb3a4f12803177ea0f48b377c086be4edf7f`, using the original
K73 fit at `303bc53017909711cf36980dfa2b23dea152bae5` and the
K7/K19/K37 audit carrier at `e0e024120deed66563312423b0a39a201441219e`.
The runtime's DONE marker and all 13 transfer-inventory entries
were verified, together with all 13 declared source hashes and
the 14 final and 17 worker manifest entries from the frozen run.
The transfer inventory SHA-256 is
`d49b394a437b602761f793655ef2aa2e84a35a9ada4976c2e4d337914a389b15`.
The canonical receipt covers all 72,270 forecast values with maximum
absolute difference 5.107e-15. An independent comparison of all 378
direct archived posterior score rows agrees at stored precision,
including integer crossing diagnostics. No model was refit or retuned.

All 6,930 common-grid pointwise forecast interval widths were
reconstructed from the verified endpoints; all 20,790 interval
endpoints and medians were independently checked using R type-8
quantiles of the saved 990 x 7 x 126 posterior quantile array,
with maximum absolute differences 5.107e-15. The original K7
baseline was verified and the median of its seven level-specific
ratios with K73 reproduced as 0.9953987453549554. Per-level ratios
are 1.133835, 1.106518, 1.042991, 0.995399, 0.929306, 0.860319
and 0.817871. These are posterior widths for estimated forecast
quantiles, not predictive intervals for future responses. The
overall median masks changes in the direction of uncertainty
across probabilities. The 36 table cells and both true mean spans
are reproduced by the completed deterministic renderer.

The full fast gate passed (74 tests; 9 sources, 68 evidence records,
47 displays, 110 cited keys, 209 active labels and 20 visual records).
The source-blob recheck requiring an explicit audit root was not
rerun by this tier. Both blue and isolated black proofs remain
208 US-Letter pages, identical extracted layout text, 11 underfull
notices, zero overfull boxes, no missing characters, unresolved
citations/references or blocking TeX diagnostics, 34 embedded fonts,
and no Type 3 fonts. Printed pages 86 and 164--165 and the black
table page were rendered and inspected. The previously approved
RNNC passages and all other figures, tables, numerical results and
bibliography are unchanged. Both proofs are untagged.

- Blue proof: `build/postdefense-grid73-complete-blue/main.pdf`
  (SHA-256 `d5093d7946c6c86705ed27dbb93132c1d915e5a070cca0df04e4877cb73f2ad2`).
- Black proof: `build/postdefense-grid73-complete-black-source/build-final/main.pdf`
  (SHA-256 `18f858673fdd5eace15e40d076452e10f81cb43ae33765d293309211e27d4559`).
- Table D.5: SHA-256 `9d2813f6d3c5e50e7c45195b7c3c2b39a7e6c20bf583f79fff17e0ac8bbb0a1f`.
- Ignored local verification: `audit-inputs/post-defense-revisions/grid73-forecast-replay/verify-replay.py`,
  `verify-pointwise-array.R`, and `verified-replay.json` in that directory.
- Deterministic table: `audit-inputs/post-defense-revisions/render-mqdesn-grid-sensitivity-complete.py`.

## 2026-12-07 completed K_fit=73 grid extension

The clean research continuation `303bc53017909711cf36980dfa2b23dea152bae5`
was complete on December 6. All 14 final and 17 worker manifest
entries were checked against their byte sizes and SHA-256. The frozen
K7/K37/K73 design matrices, training indices, forecast maps and
true quantiles at common levels agree exactly, and K37 is nested
in K73. The matching-source reproduction checks pass within 1e-10;
the K73 partial VB objective is finite and monotone. This is one
AL/VB sensitivity example with fixed prior hyperparameters, not new
theory or a uniform-in-grid convergence result.

The ignored extraction uses the saved K73 VB packet, original
fitted-feature design, archived slope-draw seed and canonical
forecast paths. The common-grid canonical RMSE values were
independently reconstructed, and all 126 draw-specific fitted RMSE
values reproduced to maximum absolute difference 4.996e-16.
The fitted 95% quantile interval-width ratio is 0.7016644771390093.
The same within-level covariance diagnostic and slope SD medians
were reproduced; the K73 median marginal slope SD ratio is
7.97024855875844. Forecast pointwise posterior interval width was
not evaluated for K73, since the saved aggregate posterior score
draws do not determine those pointwise widths. No recursive forecast
replay or model refit was undertaken. Reported numerical results
for the first three grids are unchanged.

The four-grid renderer rechecks all 35 numerical cells and both
true mean spans against pinned old and new sources. The 73-level
forecast interval-width cell is explicitly unevaluated, not imputed.
The fitted and forecast RMSE increases versus K7 are 34.31% and
46.41%, with less than 0.4% change in both forecast scores. The
extreme-quantile spans plateau around the K37 values; the fitted
intervals contract appreciably more. The discussion does not
attribute the behavior exclusively to VB or claim undercoverage.

The full fast gate passed (74 tests; 9 sources, 67 evidence records,
47 displays, 110 cited keys, 209 active labels and 20 visual records).
The source-blob recheck requiring an explicit audit root was not
rerun by this tier. All unrelated manuscript assets and the earlier
RNNC revision remain unchanged. The blue and isolated black proofs
have 208 US-Letter pages, identical extracted layout text, 11
underfull notices, zero overfull boxes, no missing characters or
unresolved citations/references, and no blocking TeX diagnostics.
Both have 34 embedded fonts and no Type 3 fonts. The changed
printed pages 86 and 164--165 were rendered and inspected, along
with the black table page. The four-column table fits the existing
width and its discussion remains on a single page. The proofs are
untagged; filing-stage accessibility remains separate.

- Blue proof: `build/postdefense-grid73-blue/main.pdf`
  (SHA-256 `7d4a541df165b954cb32087244dd7b3708e59fce7b3534b5f133bd6b2cb3ca61`).
- Black proof: `build/postdefense-grid73-black-source/build-final/main.pdf`
  (SHA-256 `29dfcec3e38e58063a76c621a6ba1754bdce95e3314f273ee8c2b3bcd96bf4fc`).
- Table D.5: SHA-256 `db13b4a96a2219eb79e5ce9305df28f106d993f91d381e8f5d89a7dbdd295b7c`.
- Local extraction: `audit-inputs/post-defense-revisions/grid73-source-extraction/extract-k73-shared-grid.R`.
- Local table verifier: `audit-inputs/post-defense-revisions/render-mqdesn-grid-sensitivity-k73.py`.
- Local provenance verifier: `audit-inputs/post-defense-revisions/update_mqdesn_grid73_records.py`.

## 2026-12-07 RNNC advisor follow-up

The two December 6 red annotations in `ae1c73a` were resolved in
the approved literature and software paragraphs. An independent
scientific review checked the scalar-response formulation and
regional joint forecast construction against Klein, Smith and Nott
(2023), Sections 4--5, and confirmed the statistical and computational
comparison. The publisher's supporting-information listing identifies
the authors' MATLAB archive. The R implementation attribution is
checked against the pinned research module and preprint appendix.
The statement of numerical equivalence is based on the author's
separate tests outside this server; these tests were not independently
rerun. The additional claim record explicitly distinguishes the
author attestation from the verified source attribution.

Compared with `ae1c73a`, the only active manuscript changes are
in Chapter 4 and Appendix D.3.1. The latter's surrounding prose was
compacted to keep the comparison discussion on one page, preserving
the experimental design and interpretation. Figure D.1, Table D.4,
the grid-sensitivity Table D.5, all other numerical assets,
Chapter 2 and bibliography are byte-identical. No simulations,
model fits or new numerical calculations were performed.

The full fast gate passed (74 tests, 9 sources, 62 evidence records,
47 displays, 110 cited keys, 209 active labels, 20 visual records).
The source-blob recheck requiring an explicit audit root was not
rerun by this tier. Both blue and isolated black proofs have 208
US-Letter pages, identical extracted layout text, 11 underfull
notices, zero overfull boxes, no missing characters, unresolved
citations or references, or blocking TeX diagnostics. Each contains
34 embedded fonts, no Type 3 fonts. Printed pages 65--66, 86 and
162--165 were rendered and checked; the appendix discussion fits
on page 162 and the table and figure remain together on page 163.
Blue revision markup is retained, and neither red annotation appears.
The proofs are untagged; filing-stage accessibility remains separate.

- Blue proof: `build/postdefense-rnnc-advisor-final-blue/main.pdf`
  (SHA-256 `51f804d4e87096dd23a2387e6283edf84ffb505c5d07748a9898797a76d8a990`).
- Black proof: `build/postdefense-rnnc-advisor-final-black-source/build-final/main.pdf`
  (SHA-256 `98fdca6092ce3aefcf003d3cb1543fabde1d29033476ccac0cc2d9918478ffdf`).
- Local reconciliation: `audit-inputs/post-defense-revisions/update_rnnc_advisor_records.py`
  and the ignored comment-by-comment plan.

## 2026-12-05 integrated advisor responses and DESN checkpoint

Merged the advisor-reviewed main (`8ed3939`) into the DESN revision
branch without conflicts (merge `e06099e`), keeping the prior DESN
checkpoint `2f7351e` as an ancestor. A five-comment reconciliation
checked the exact advisor snapshot, the frozen Corrected-3
covariate specification, the CRPSS formula, and the unchanged
Figure 2.3 asset. The skill score interpretation follows
1 minus the mean method CRPS divided by the mean seasonal-climatology
CRPS; 0.5 corresponds to a 50% reduction for the positive reference
score. The count is deliberately omitted from the new covariate
reminder at the author's request, and is retained in Section 2.4.1.
The local reconciliation record retains the comment-level decisions.
No references or results were changed, and no new research fits
were performed.

Compared with the DESN checkpoint, the only changed active manuscript
source is the river chapter. The Chapter 4 and Appendix D source,
figures, tables, and bibliography are unchanged. The deterministic
grid-sensitivity verifier reproduces all 27 table cells and both
mean quantile spans, with the existing table hash unchanged.
All 74 fast-gate tests passed (9 sources, 61 evidence records,
47 displays, 110 cited keys, 209 active labels and 20 visual records).
The source-blob recheck requiring an explicit audit root was not
rerun by this tier.

Both proofs have 208 US-Letter pages, byte-identical extracted text,
11 underfull notices, zero overfull boxes, no missing characters or
unresolved references/citations, and no blocking TeX diagnostics.
Each contains 34 embedded fonts and no Type 3 fonts. The affected
Chapter 2 pages and DESN comparison pages were inspected in the
combined review proof; the final rendered page 33 confirms the
conclusion fits without an isolated continuation page. The five
advisor comments are absent from the compiled document and the new
review markup is blue. The black proof was built with the color
switch disabled in an isolated source copy. Both are untagged;
accessibility conformance remains a separate filing check.

- Blue proof: `build/postdefense-river-advisor-and-desn-blue/main.pdf`
  (SHA-256 `5280c3c148a47d5f3d47d7d546f51700d0068e52f4b3a102bd7473537bcb689e`).
- Black proof: `build/postdefense-river-advisor-and-desn-black-source/build-final-review/main.pdf`
  (SHA-256 `74f455b83bccaadca9635baf64e02ecfaad507548f71312bcb735ce535fb8937`).
- Reconciliation verifier: `audit-inputs/post-defense-revisions/update_river_advisor_records.py` (ignored local record).

## 2026-12-05 reader refinement: quantile separation and K notation

Verified 29 source-manifest entries and 12 pinned artifacts. The
deterministic table verifier now reproduces all 27 numerical cells
and both DGP mean quantile spans, with the 0.95-minus-0.05 means derived
from the frozen common-grid summary. Independent checks matched
forecast means at all seven levels over 990 targets; source claim
ART-QDESN-GRID-004 records the additional evidence. Mean span and
posterior interval width remain distinct; no additional simulations or
model fits were performed.

The full fast gate passed (74 tests; 9 sources, 58 evidence records,
47 displays, 110 cited keys, 209 active labels, 20 visual records).
This tier did not rerun the source-blob check requiring an explicit
audit root. The reader refinement preserves the original main
simulation and RNNC results. The final appendix subsection is two
pages; the table is centered at 86% text width with space for a
future fourth fitted-grid column. A float boundary prevents the
primary multiquantile figure from splitting the new paragraph.

After the author requested removal of the general scoring clarification,
the proofs were rebuilt and the forecast-score page was rechecked.
The K_fit/K_eval distinction remains in the supplementary analysis.
The author subsequently refined the final paragraph to make the CQR
connection and motivation for averaged loss explicit. The new proofs
were rebuilt and printed page 166 inspected; the subsection still
occupies two pages. Both blue and isolated black proofs have 209 US-Letter pages,
byte-identical extracted text, 11 underfull notices, zero overfull
boxes, no missing characters or unresolved references/citations,
and no blocking TeX diagnostics. Both contain 34 embedded fonts
and no Type 3 fonts. Printed pages 72, 75, 85--87 and 165--166
(physical pages 85, 88, 98--100 and 178--179) were rendered and
inspected, along with the black table page. The proofs are untagged;
accessibility conformance remains a separate filing check.

- Blue proof: `build/postdefense-mqdesn-grid-final-discussion-blue/main.pdf`
  (SHA-256 `cc04735ffa8b45d318de7ed23f16e3d84938a78df29f3c83f628149ad4a97c7a`).
- Black proof: `build/postdefense-mqdesn-grid-reader-refined-black-source/build-final-discussion/main.pdf`
  (SHA-256 `d947485675856f8957473eaac61dbe314e893301f76c222db3f7b7bdbd608545`).
- Table: `tables/ch04-qdesn/mqdesn_grid_sensitivity_display.tex`
  (SHA-256 `8bd1df46197dd525fbaf286f81586a2ca4f56f873f1cbe85a296c797048dff57`).
- Local verifier: `audit-inputs/post-defense-revisions/render-mqdesn-grid-sensitivity.py`.
- K_fit=73 has not yet been incorporated.

## 2026-12-05 preliminary MQ--DESN grid sensitivity and CQR

Verified 29 source-manifest entries and nine pinned artifact hashes.
The ignored deterministic table verifier reproduced all 21 numerical
cells against the frozen K=7,19,37 AL/VB common-grid results, including
the median of the level-specific median slope-SD and interval-width
ratios. The CQR citation uses the existing verified bibliography entry
and the committee-supplied paper. The independent scientific review
confirmed the common-slope restriction, repeated-response score
covariance, finite indexed prior, and interpretation of the fitted
and forecast interval summaries. No model fit or forecast replay
was performed. The original simulations and previous RNNC revision
were preserved.

The full fast gate passed (74 tests; 9 research sources, 57 evidence
records, 47 registered displays, 110 cited keys, 209 active labels
and 20 visual records). As usual, the source-blob recheck requiring an
explicit audit root was not rerun by this tier. A focused comparison to
the pre-edit chapter and appendix records only the two Chapter 4
insertions, Appendix D.3.2, and the typography-only repair to bold
Greek matrix symbols already used in Appendix D. The final table
layout fits the existing dissertation text width and an eventual
fourth numerical column.

Both proofs have 208 US-Letter pages and byte-identical extracted
text, 11 underfull notices, zero overfull boxes, and no unresolved
citations, references or blocking TeX diagnostics. Each contains
34 embedded fonts and no Type 3 fonts. Printed pages 72, 86, 155--157,
164--165 and 195 (physical pages 85, 99, 168--170, 177--178 and 208)
were rendered and inspected. The two-page subsection keeps the table
with the experimental design and the covariance discussion together
on the following page. The black proof was built in an isolated copy
with the review-color switch changed; the table page was inspected.
The proofs remain untagged and do not establish accessibility conformance.

- Blue proof: `build/postdefense-mqdesn-grid-cqr-blue/main.pdf`
  (SHA-256 `aa294feec47c6f8567525206eaf4433262b15db30f6229aaa8bb42db01248549`).
- Black proof: `build/postdefense-mqdesn-grid-cqr-black-source/build/main.pdf`
  (SHA-256 `62111c270379c33074d5ca011106a9701122d19153459715f5fde04cdfa61651`).
- Table: `tables/ch04-qdesn/mqdesn_grid_sensitivity_display.tex`
  (SHA-256 `ff12169f37d1045311c6fe336bd18f4c33386bf80f79fdd6dc2e917391bc9226`).
- Local table verifier: `audit-inputs/post-defense-revisions/render-mqdesn-grid-sensitivity.py`.
- Final K=73 evidence has not been incorporated; the source run was left
  undisturbed.

## 2026-12-05 RNNC supplementary comparison

Verified the source commits, six source-summary hashes, 38 output-manifest
entries and 336 RNNC configuration--series evaluations. All five score-table
rows and all 28 model/period/probability RMSE summary rows were checked
against the saved final research results. The figure is a vector PDF with
embedded Nimbus Sans fonts, consistent axes and distinguishable model
curves. The two new displays reproduce the existing summaries; no new
scientific computations or original simulation changes were required.

The full fast gate passed (74 tests; 9 research sources, 52 evidence
records, 46 registered displays, 109 cited keys, 207 active labels and
20 visual records). The source-blob recheck requiring an explicit audit
root was not rerun by this fast tier. The local artifact checks are
recorded in the source manifest and ignored post-defense revision records.
The focused pre-edit comparison confirms three insertions in the manuscript
and no replacement of prior Chapter 4 revisions.

Both proofs have 205 US-Letter pages and byte-identical extracted text.
Each has 11 underfull notices, no overfull boxes, no undefined citations
or references, and no blocking TeX diagnostics. The blue proof contains
34 embedded fonts and no Type 3 fonts. Printed pages 86, 95, 162--163 and
187 (physical pages 98, 107, 174--175 and 199) were rendered and inspected.
The subsection was shortened to two pages without reducing the body or
display font sizes; its table and figure share the final page. The black
proof was built from an isolated copy with only the review-color switch
changed, and its combined display page was inspected. Both PDFs remain
untagged; this check does not establish accessibility conformance.

- Blue proof: `build/postdefense-qdesn-rnnc-comparison-blue/main.pdf`
  (SHA-256 `a0a52f6a1bc2473e58bc49d20dfc867e81ac9b9e28c68d5bf51f67b27dd22cad`).
- Black proof: `build/postdefense-qdesn-rnnc-black-source/build/main.pdf`
  (SHA-256 `feb7d4221bf6c9b44a7fe0f44ec4345e6c61a23049477dcbc8d452cdae3436ed`).
- Figure: `figures/ch04-qdesn/joint_qdesn_simulation/rnnc_supplementary_quantile_rmse.pdf`
  (SHA-256 `e149e4f60eec9c3f5c41c78b4dbba9ff98a48148f829a023711d70962e686bb6`).
- Local figure/table generation: `audit-inputs/post-defense-revisions/render-rnnc-supplementary-displays.R`.
- Point 5 remains deferred pending review of the K=73 sensitivity evidence.

## 2026-12-05 RNNC literature discussion

Chapter 4 cites Klein, Smith and Nott (2023) with the verified DOI and
bibliographic metadata. The discussion describes the copula formulation,
ridge prior, predictive quantiles, marginal estimation, and the author's
contrast with direct quantile regression and adjacent-coefficient
shrinkage. The numerical results are unchanged.

All 74 fast-gate tests passed. The 202-page blue proof has ten underfull
notices, no overfull boxes or blocking diagnostics, and 32 embedded
fonts with no Type 3 fonts. Printed pages 66--67 and the bibliography
entry on printed page 184 were rendered and inspected.

- Blue proof `build/postdefense-qdesn-rnnc-blue/main.pdf`
  (SHA-256 `c55949fc2c7d9e554adec0cd9d3d69ec104c431c3188c1d5fc29dae2a64de68b`).

## 2026-12-04 DESN sensitivity discussion

Section 4.4.3 gives the five-value reference RHS scale grid, the
additional study-specific comparisons, joint prior scales, and the
repeated reservoir realizations. The wording follows the author's
approved compact discussion and the completed calibration evidence.

The 201-page blue proof passed all 74 fast-gate tests, with ten
underfull notices, no overfull boxes or blocking diagnostics, and 32
embedded fonts with no Type 3 fonts. Printed pages 78--79 were rendered
and inspected.

- Blue proof `build/postdefense-qdesn-sensitivity-blue/main.pdf`
  (SHA-256 `8cb43b78741cba0824ff0ff837db4f6fa9ce4964132a30599ea9c03cdb455650`).

## 2026-12-04 regional electricity-price reservoir table

The 38 supplied specifications match the archived registry across all
114 region--fold records. Each printed layer size, historical lag, leak
rate and target radius was checked against the specification CSV. The
table uses bidding-zone names and a common historical-lag column. The
two-page table repeats its heading and keeps the zones of each country
together. Section 4.4.3 references Table D.5 and the renumbered Table D.6.

All 74 fast-gate tests passed. The 200-page US-Letter review proof has
ten underfull notices, no overfull boxes or blocking diagnostics, and
32 embedded fonts with no Type 3 fonts. Printed pages 76--77 and
161--163 were rendered and inspected.

- Blue proof `build/postdefense-qdesn-pricefm-spec-blue/main.pdf`
  (SHA-256 `5a1f7ded6ce16017462d2b22c162174e3d2c3a483db2eddcedcfbe0711736ddc`).

## 2026-12-04 single-quantile table wording

The caption, table note and Section 4.4.3 reference use the author's
requested neutral wording. Printed pages 76 and 157 were inspected.
The 198-page review proof passed all 74 fast-gate tests, with ten
underfull notices and no overfull boxes or blocking diagnostics.

- Blue proof `build/postdefense-qdesn-single-spec-blue/main.pdf`
  (SHA-256 `8b1dd9f4b1e602229d221805a18526663501b070c96aedb4841b6e01101b363d`).

## 2026-12-04 simplified single-quantile specification table

Table D.1 now presents the nine AL check-loss reservoir settings, with the
likelihood identified in its caption. Each retained numeric row matches
the preceding verified proof exactly. Section 4.4.3 identifies the scope
of Table D.1 and continues to reference Tables D.2 and D.5.

All 74 fast-gate tests passed. The 198-page blue proof has ten underfull
notices and no overfull boxes or blocking diagnostics. Printed pages 76,
157, and 158 were rendered and inspected, including the complete score
definition immediately following Table D.2.

- Blue proof `build/postdefense-qdesn-al-spec-blue/main.pdf`
  (SHA-256 `88810b733a75270761a411d0763e662b1e00febf057c15394a0e69420006b556`).

## 2026-12-04 separate DESN specification tables

The three Appendix D tables report 18 single-quantile forecast check-loss
settings, eight shared multiquantile designs, and two streamflow
reservoirs. All numeric settings were checked against the selected source
configurations. The 54 single-quantile chain contracts agree with their
registered hashes, and the selected fits agree across both forecast
windows. The three references resolve from printed page 76. Tables D.1,
D.2, and D.5 were inspected on printed pages 158, 159, and 162.

All 74 fast-gate tests passed. The blue proof contains 199 US-Letter pages
and 32 embedded fonts. The build reported ten underfull notices, zero
Type 3 fonts, and no overfull boxes or blocking diagnostics.

- Blue proof `build/postdefense-qdesn-study-tables-blue/main.pdf`
  (SHA-256 `20150cc9f2034c18b25670bbac2eb7eee1f6de93a2d3686f5faa07ca2d7f5346`).

## 2026-12-04 selected DESN specifications

Table D.1 gives retained settings for the Chapter 4 comparisons. Its
eight multiquantile rows were checked against the selected configurations.
The ranges for the single-quantile forecasts were checked against 78
protected chain records. The two streamflow rows match the retained
reservoir settings and issued-window prior scales. The electricity-price
row gives the verified regional count and input windows.

All 74 fast-gate tests passed. The review proof has 198 US-Letter pages,
32 embedded fonts, ten underfull notices, and zero Type 3 fonts. The build
reported no overfull boxes or blocking diagnostics. Printed page 76 and
pages 157–160 were inspected. Table D.1 fits on printed page 158, and
Appendix D.4 begins after both tables in Appendix D.3.

- Blue proof `build/postdefense-qdesn-point2-blue/main.pdf`
  (SHA-256 `8e01e3a1d56cf7e906e4ea4984f2fd7c3c6fadd891035aed750c4fab4f6d2c1f`).

## 2026-12-04 DESN selection diagram

Figure 4.1 names the three stages and uses dashed arrows to show the
corresponding VB starting values for the Q--DESN and MQ--DESN MCMC fits.
Printed page 78 was inspected in the 196-page blue proof. All 74 fast-gate
tests passed, with no overfull boxes or blocking diagnostics.

- Blue proof `build/postdefense-qdesn-selection-diagram-blue/main.pdf`
  (SHA-256 `901d7bc1adfb886bea8b9575dbf365fb35148c8ac5519f4e982628c14aacf2f2`).
- The updated MCMC label and caption were inspected on printed page 78 of
  `build/postdefense-qdesn-mcmc-label-blue/main.pdf`. All 74 tests passed.
- The final scope check labels the diagram as the three-level search and
  notes that selection criteria and evaluation periods varied by study.
  Printed pages 77–78 were inspected in the 196-page proof
  `build/postdefense-qdesn-selection-reviewed-blue/main.pdf`
  (SHA-256 `8eba343706f77d7e15a6d46d9b69a3cdf7b49cc9c473b30415d5d0732ea714ed`).
  All 74 tests passed, with no overfull boxes or blocking diagnostics.

## 2026-12-04 DESN selection clarity

Section 4.4.3 introduces the median and tail comparison before defining its
probabilities and fitting sequence. It states the two averaging steps in
the validation criterion and explains which settings carry into the final
fits. Figure 4.1 and its caption identify the same three levels. All 74
fast-gate tests passed. Printed pages 76–78 were inspected in the 196-page
blue proof, with no overfull boxes or blocking diagnostics.

- Blue proof `build/postdefense-qdesn-selection-clarity-blue/main.pdf`
  (SHA-256 `a66392d9b17084c9e1f494b1a10144b8bf26fe9e445daa58f69ded0a91006071`).
- The follow-up wording specifies separate sensitivity analyses for prior
  hyperparameters and reservoir seeds. Printed page 78 was inspected in
  `build/postdefense-qdesn-sensitivity-wording-blue/main.pdf`. All 74
  fast-gate tests passed.

## 2026-12-04 DESN paragraph formatting

Section 4.4.3 uses ordinary prose paragraphs. Printed pages 76–78 were
inspected in the 197-page blue proof. All 74 fast-gate tests passed and the
build reported zero overfull boxes or blocking diagnostics.

- Blue proof `build/postdefense-qdesn-plain-paragraphs-blue/main.pdf`
  (SHA-256 `e02d5db36a98c641a5fefd0a6edbaae1fc7f37515600c54f83ef780341991b0d`).

## 2026-12-04 interlayer reduction check

The short description of the reduced forecast fit was removed from
Section 4.4.3. Its configuration and result provenance are retained in the
ignored post-defense plan. All 132 protected forecast contract hashes
matched their registry, including 78 Q-DESN chain records. The single
reduced specification supplied both forecast evaluation windows.

The blue review proof has 197 pages. Printed pages 76–77 were inspected.
All 74 fast-gate tests passed, with zero overfull boxes or blocking
reference or label diagnostics in the compiled proof.

- Blue proof `build/postdefense-qdesn-reduction-review-blue/main.pdf`
  (SHA-256 `d61dec01a59102f9781655a6fd9f87270b4950cfe7f09034464ccd8f43c1954b`).

## 2026-12-04 reservoir specification and selection

Section 4.4.3 and Figure 4.1 now describe the settings compared and held
fixed, the Gaussian comparisons, selection by mean forecast check loss
across three quantiles, and the later fits. The three-level selection rule
and sigmoid comparison come from the author. The source records for the
single-quantile Gaussian-error exAL fit at `p=0.05` give a 17-by-18
projection of the first-layer state. The protected scores agree with the
reported table. The ignored post-defense plan records the fit identifiers
and source commits.

All 74 fast-gate tests passed. Both proofs contain 196 US-Letter pages and
have identical extracted layout text. Both are untagged, with 32 embedded
fonts, ten underfull notices, and zero overfull boxes, undefined citations
or references, duplicate labels, or fatal diagnostics. The rendered
review covered printed pages 69 and 76–79.

- Blue proof `build/postdefense-qdesn-specification-blue/main.pdf`
  (SHA-256 `73b7799263fb17cc080ff8406ef601e0374e3f2d489410d68af4ec8a981469db`).
- Black proof `build/postdefense-qdesn-specification-black/main.pdf`
  (SHA-256 `6424351221019b12d37449971b12636fd270a5fa19565191ba354e548469db1d`).
- Shared extracted layout text SHA-256
  `b9b680ac52342e0a1fc8ca273b19249c82efda6353ec381902b13e5823610598`.

## 2026-12-04 DESN validation paragraph

The opening of Section 4.4.3 now describes fitting on earlier observations,
forecasting from successive validation origins, and comparing the
candidates against the same observations at each horizon. All 74 fast-gate
tests passed. The blue and black proofs have identical extracted text and
196 pages. Both have 32 embedded fonts, ten underfull notices, and no
overflow or blocking diagnostics. Printed page 76 was inspected.

- Blue proof `build/postdefense-qdesn-selection-opening-blue/main.pdf`
  (SHA-256 `e7e79e794e7c9224044161c80cdbcb9877ffaf586017a469d63097da8e23e934`).

## 2026-12-04 empirical rationale for DESN selection

Section 4.4.3 now states the temporal comparison and explains why both
outer AL quantiles were checked. The historical streamflow stage completion
record documents the fitted upper-quantile excursions. Its locator and hash
are in the ignored post-defense Q-DESN plan. The matched-design simulation
comparison was checked against the
[pinned article](https://github.com/AntonioAPDL/Bayesian-Quantile-Regression-withDeep-Echo-State-Network-Features---Thesis/blob/aa613b056b054edd9347eeb4739bd4bce0c92818/main.tex#L879-L916).
The qualitative transfer observations and final simulation result are
recorded in `CLM-QDESN-011` and `ART-QDESN-008`.

All 74 fast-gate tests passed. Both proofs contain 196 US-Letter pages and
have identical extracted layout text. Both PDFs are untagged and contain
32 embedded fonts, with zero Type 3 fonts. Each build reported ten
underfull notices and zero overfull boxes, undefined citations or
references, multiply defined labels, or fatal diagnostics. Printed pages
76–78 were inspected after rendering.

- Blue proof `build/postdefense-qdesn-selection-academic-blue/main.pdf`
  (SHA-256 `88be0f10976e29e8bfc4745aca1ba734cf674157cb57dc4a08e74bb4bfb54a9c`).
- Black proof `build/postdefense-qdesn-selection-academic-black/main.pdf`
  (SHA-256 `c0a20199833e6818a6dbe6c59d386813746a51f2d6909c548caed633ae1c6c0a`).
- Shared extracted layout text SHA-256
  `266e10a03a148db8ae6a56a73123449d4b0c8a782fa417e47a626e0e4bfe4fc0`.

## 2026-12-04 Gaussian regression terminology and posterior

The scaled-ridge derivation in the legacy Gaussian DESN supplement
(`82a8e70b1306aa2f36cf67ac8da65e6052df2c91`), the archived streamflow
and simulation fitting code, and the Normal DESN package implementation agree
on the fixed-design normal–inverse-gamma posterior. A small deterministic
algebra check matched the appendix's residual-sum-of-squares expression
and posterior factors to the equivalent archived calculation. The chapter
distinguishes the scaled ridge prior for Gaussian mean regression from
the coefficient priors in the quantile models. The regularized-horseshoe fit
is described as an iterative variational approximation.

All 74 fast-gate tests passed. The blue and black proofs contain 196
US-Letter pages and have identical extracted layout text. Both report 32
embedded fonts, no Type 3 fonts, ten underfull notices, and no overfull,
undefined-reference, duplicate-label, or fatal diagnostics. The PDFs are
untagged. The rendered review covered printed pages 76–77, 88, and 156
for the model explanation, diagram, forecast comparison, and posterior
equations. The quantitative result tables were unchanged.

- Blue proof `build/postdefense-qdesn-gaussian-blue-final/main.pdf`
  (SHA-256 `9a278fa4202ab16bbab504bbbddf7f59703aa0403a3fc0520e9fc2a4f6e33039`).
- Black proof `build/postdefense-qdesn-gaussian-black-final/main.pdf`
  (SHA-256 `b9e6ee13f2322d0f30e68337e09446f0cfae945d063d097c1d3cac408759187a`).
- Shared extracted layout text SHA-256
  `624e8d5e29ad8130583d1d2e1290d62e630e90b3d3dd360ddc71542bb36c7eca`.

## 2026-12-04 post-defense DESN selection revision

Section 4.4.3 describes temporal validation, the staged Gaussian and AL
screening comparisons, and the author-confirmed transfer observations. The
three-level AL figure distinguishes median and tail assessment. Appendix D
gives the separate initialization sequence. The existing numerical results
and tables were retained. The qualitative development observation is
recorded separately in `CLM-QDESN-011`.

The fast gate passed all 74 tests. The blue and black proofs contain 194
US-Letter pages with identical extracted layout text. Both contain 32
embedded font records and no Type 3 fonts. TeX reported ten underfull
notices per proof and zero overfull, undefined-reference, duplicate-label,
or fatal diagnostics. The PDFs are untagged. Physical pages 88–90 and
167–168 were rendered for review, including the diagram on printed page 77
and the initialization equations on printed page 155.

- Blue proof `build/postdefense-qdesn-selection-blue-final/main.pdf`
  (SHA-256 `caf797fdf1d6f8512e6b0871ac4d06900372d8540890d236e2d07fefcf8ce93a`).
- Black proof `build/postdefense-qdesn-selection-black-final/main.pdf`
  (SHA-256 `26f968897579523f0ce22e188da4a2128fcf9308987fe8700f5a058d97f40e31`).
- Shared extracted layout text SHA-256
  `b4bd48fad1c0460dc5680f7ce2ef8f549a40f854a885300e18332b76cc0b9918`.

## 2026-12-04 river chapter presentation pass

Chapter 2 and Appendix B incorporate the author's prose cuts and the
variational state projection. The four table notes and Figure B.1 headings
were checked in the compiled document. The frozen Corrected-3 table inputs
and numerical entries were verified, and the importer reproduced the four
revised tables in an isolated copy.

The full fast validation passed all 74 tests. Both proofs have 195 US-Letter
pages, 32 embedded fonts, ten underfull notices, and zero overfull boxes or
blocking reference, citation, or label diagnostics. The PDFs are untagged.

- Blue proof: `build/postdefense-river-polish-blue-final/main.pdf`
  (SHA-256 `7291f8e529b1d011e8a671add0e844f839b90da293da98d51b765bd6de1e8ab2`).
- Black proof: `build/postdefense-river-polish-black-final/main.pdf`
  (SHA-256 `e0d0557ce49ef8cacb87a7a93f2e310e9b2bb61b11185c9d327318f0740ef642`).
- The extracted layout text is byte-identical
  (SHA-256 `3d49f3fc8e35bcc0ac5f0bc4eedf62e466bb8c27cc8a9ead07fc2256fcdfecb7`).

The Chapter 2 discrepancy definition is on printed page 17 and the Appendix
B.3.2 projection is on printed page 142. The rendered review covered the
December forecast figures, the revised table notes, the fitted-quantile
headings, and the discrepancy and variational update equations. See
`docs/post-defense-river-discrepancy-20261204.md` for the presentation changes
and prior verification.

## 2026-12-04 post-defense river discrepancy interpretation

Chapter 2 now records the algebraic identity
`F_t' delta_t^j = mu^j_{p0,t} - mu^o_{p0,t}` and the corresponding channel
interpretation. The fitted-trajectory prose and `ART-ENV-010` record were
corrected so that the gauge location contains the shared trend--seasonal state
and transfer contribution, while source discrepancies enter the product
equations. `CLM-ENV-011` records this boundary at the fixed Corrected-3 commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`. No incomplete terminal diagnostic
or historical discrepancy graphic was activated. Appendix B gives the
posterior mean and variance of the projected discrepancy from the smoothed
state moments and distinguishes this latent quantity from an observed
product--gauge difference.

The complete fast gate passes all 74 tests and all source, style, provenance,
advisor, import, structure, and dependency controls. The blue proof is
`build/postdefense-river-discrepancy-blue-final/main.pdf`: 198 US-Letter pages,
8,314,613 bytes, SHA-256
`502876838eddb238166654bb41f96857a4b11609508d40a7154eca6c79a49d24`.
The black comparison proof has 198 pages, 8,314,048 bytes, SHA-256
`ae3939b8ab5c567d766b863a477d3206276f72a25c291720ab1f4350e22ecc9b`.
Their extracted layout text is byte-identical
with SHA-256
`a21039a652b22a4cb905a57580ac43ef4c83b4c48668aa6044bf5eb9a0f64056`.
Both logs have ten underfull and zero overfull notices and no blocking citation,
reference, duplicate-label, rerun, emergency-stop, or fatal diagnostic. All 32
fonts are embedded and none is Type 3; the PDFs remain untagged.

The chapter and appendix sources passed the final voice/style scan and a
targeted check for first-person singular, third-person self-reference,
engineering terminology, generic promotional language, and process-oriented
prose. The active river figures have white canvases, coherent units and flow
references, and uncertainty definitions matched by their captions. Physical
pages 29 and 154--160 were rendered and inspected. The float boundary keeps
the definitions and posterior projection together on page 155, and the
condensed final computational paragraph prevents an orphan appendix page. The
complete scope and evidence are in
`docs/post-defense-river-discrepancy-20261204.md`. This validation does not
claim a scientific refit, independent Overleaf build, advisor approval, or
remote publication.

## 2026-12-03 river-display consistency and Table B.3 curation

The Figure 2.2 renderer now uses the white canvas, title/axis treatment, and
labeled flow references used by Figure 2.3 while preserving the distinct
two-panel gauge-based comparison. Two independent renders and the tracked
asset have SHA-256
`ae17dee9e711f164a94b255224c5456094c38d5ba15bf437e66941ca7fdbf376`.
The source inputs remain fixed to the clean Corrected-3 commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`.

Table B.3 omits N-M-T1 at the author's request and has SHA-256
`075f58784ac6db11064000ef1fea49c5223bf32ca2181627fe4ab28517faec42`.
The importer reproduces this bounded thesis transformation after checking the
fixed source table. The connected appendix sentence and structural regression
test were updated.

The complete fast gate passes all 73 tests. The blue review artifact is
`build/postdefense-river-display-consistency-blue/main.pdf`: 198 US-Letter
pages, 8,311,979 bytes, SHA-256
`ef118ce5b4f14c9effa61c0620bfaa9863f35540613fa463b0d46699e0bdeb05`.
The log has ten underfull and zero overfull notices and no blocking TeX
diagnostic. All 32 fonts are embedded and none is Type 3; the PDF remains
untagged. Physical pages 37, 39, and 151 were inspected. Complete scope and
evidence are in `docs/river-display-consistency-20261203.md`.

## 2026-12-03 post-defense fitted river interpretation

The third river unit adds selected-fit exAL shape and scale summaries and a
single combined dry/wet fitted-quantile display. The source authority is the
clean Corrected-3 commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`. The import helper verified the
fixed hashes, exactly 21 rows in each parameter CSV, every displayed median
and interval endpoint after four-decimal rounding, and byte-identical figure
panels. No scientific fit or research-source write was performed.

The complete fast gate passes all 72 tests together with the research,
editorial, advisor, author-comment, final voice/style, Chapter 5,
manuscript-import, provenance, accessibility, citation, label, dependency,
and structure controls. The blue review artifact is
`build/postdefense-river-fitted-final-blue/main.pdf`: 198 US-Letter pages,
8,297,272 bytes, SHA-256
`5e37ecaac4cd36205dc6b8be1eca776e9089080484921c5433da92e6ba32d28f`.
The black artifact has 198 pages, 8,296,893 bytes, SHA-256
`998bd57170b33e2029fb812c1d4b013921ad4e1e4079b6046017195151693df0`,
and byte-identical extracted layout text. Both logs have ten underfull and zero
overfull boxes, with no blocking citation, reference, duplicate-label, rerun,
emergency-stop, or fatal diagnostic. All 32 fonts are embedded and none is
Type 3; the PDF remains untagged under the recorded TeX Live 2018 boundary.

Physical pages 42--46, 148, and 152--154 of the final blue proof were rendered
and inspected. The earlier calibration displays precede the uninterrupted new
subsection; both normal-size parameter tables and the combined trajectory
figure are complete and legible. The exact evidence, exclusions, and hashes
are in `docs/post-defense-river-fitted-interpretation-20261203.md`. This
validation does not claim an independent Overleaf build, advisor approval, or
remote publication.

## 2026-12-03 post-defense river comparison revision

The second river unit adds one deterministic two-panel gauge-based forecast
display, reorganizes the unchanged aggregate results by forecast information,
and supplies the corresponding main-text and Appendix B interpretation. The
renderer requires the clean Corrected-3 commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`, verifies five input hashes and the
saved representation dimensions, and performs no fitting or resampling. Two
renders and the tracked PNG have the same SHA-256,
`171f4ddb11e6c3c891161d71b8318c81a88140371c72b1e14d4c2f492a0b1e3f`.
An independent row-keyed comparison confirms that all nine Bayesian rows in
Table 2.1 retain their source values.

The 71-test fast gate passes together with the research, editorial, advisor,
author-comment, final voice/style, Chapter 5, manuscript-import, appendix,
display, accessibility, citation, label, dependency, path, secret, and
structure controls. The blue review artifact is
`build/postdefense-river-comparison-blue/main.pdf`: 193 US-Letter pages,
4,204,284 bytes, SHA-256
`33bba0850aa405ec3a07e8378fb6fd12b279384c110e7e0949b582b31bdd2104`.
The black artifact has 193 pages, 4,203,984 bytes, SHA-256
`d78364fb8c9a4d0fb70eb8abc8a46d16c08b45944cbb435de02696ef7078cef7`,
and byte-identical extracted layout text. Both logs have ten underfull and
zero overfull boxes, with no blocking citation, reference, label, rerun,
missing-file, or fatal diagnostic. All 32 fonts are embedded and none is
Type 3; the PDF remains untagged under the recorded TeX Live 2018 boundary.

Physical pages 36--41 and 146--148 of the blue proof were inspected. The new
figure and caption, grouped aggregate table, source-inclusive transition,
all-origin qualification, margins, and page breaks are complete and legible.
The exact evidence and reproduction command are in
`docs/post-defense-river-comparison-20261203.md`. This validation does not
claim an independent Overleaf build, advisor approval, or remote publication.

## 2026-12-03 post-defense river objective revision

The first river revision changes only `chapters/03-research-b.tex` and the
switchable review-color definition in `preamble.tex`.  The revised opening
states the future gauge predictive target before predictive synthesis and
computation.  The explanation following the state-space equations distinguishes
the gauge channel from source channels and describes how evolved discrepancies
connect issued ensemble members to the common future state.
The computation subsection now describes the inherited ISVB particle
approximation, scale fixing, and importance-weight degeneracy before stating
how the joint Laplace--Delta approximation avoids the stochastic weighting
step.  The synthesis subsection identifies synthesis as a post-fit combination
of quantile-specific models rather than the primary inferential target.

The fast gate passed all 71 tests together with the research-audit,
editorial-audit, advisor-response, author-comment, final voice/style,
Chapter 5, manuscript-import, provenance, citation, label, dependency, and
structure controls.  The blue review artifact is
`build/postdefense-river-objective2-blue/main.pdf`: 191 US-Letter pages,
3,989,792 bytes, SHA-256
`dd6ee548d6a5269a568d75e77334fca6d2d996c4d37d32c98f23e60a089c2e9c`.
The black comparison artifact has the same page count, SHA-256
`992955b7efeff3c7025de999751c5dbcebe1cc3771fce18b20092fd8b89d5fa6`,
and byte-identical extracted layout text.  Both logs have ten underfull and
zero overfull boxes, with no blocking citation, reference, label, rerun,
missing-file, or fatal diagnostic.

Physical pages 25, 31, and 32 were rendered from the blue review artifact.  The
revised contribution, computation, and synthesis paragraphs are visibly blue
and legible; their page breaks, equation adjacency, margins, and transition to
unchanged black text are sound.  No
research computation or external source was changed.  This is a local review
unit, not an independent Overleaf build, advisor approval, or filing artifact.

## 2026-11-12 sentence-removal promotion and Drive readback

The integration `e7f1f1f649729d53c6fa6a64466077c2d2540302` has the
recorded baseline and implementation parents and exactly matches the
release-tested implementation tree. The merged source-aware gate passed
all 71 tests before command-line Git publication and fresh main readback.
The accepted 3,987,188-byte PDF was uploaded to the requested Drive folder.
Connector metadata and folder listing verify its identity and destination;
raw-file and readable-content readbacks succeeded, with the removed
sentence absent. The connector does not expose a remote checksum, so the
recorded SHA-256 describes the local uploaded artifact, not an independently
computed hash of the Drive copy. No Overleaf build is claimed.

## 2026-11-12 single-sentence removal release

All 71 tests, 132 immutable import-source checks, additional migration
controls, and the uninterrupted release build pass after the requested
Chapter 5 sentence deletion. Literal source comparison confirms no other
manuscript change. The current proof is
`build/release-20261112T060155Z/main.pdf`: 189 US-Letter pages, 3,987,188 bytes,
SHA-256 `f9da6ff8d05299dca8978b3a9e6f569427cb353ce811dd8a850a5157f07ad894`.
The log has ten underfull and zero overfull boxes, without blocking citation,
reference, label, rerun, or fatal diagnostics. Only physical page 108 differs
in a whole-document layout-text comparison, and that page was rendered and
inspected. All scientific assets and results remain unchanged.

## 2026-11-12 verified polish integration

The integration commit `783d5ef613e5721ff54b96b24e0a240ebc2185d0` has
parents `a56b66e256245436f5a93af65efa16ca35bba0cd` and
`f7c3125e7733bdf91de10f30ed3fb60df03f4a6c`. Its tree is
`10a2ffb52f5313a778a79a20fd2d77030feae143`, identical to the tested
editorial tree. The combined-tree source-aware fast gate passed all 71
tests and 132 immutable source checks. GitHub main and the integration
branch were freshly fetched and read back at that merge commit. The
accepted proof is reused because the merge changes no manuscript bytes.
This following documentation receipt records those completed checks and
does not assert an Overleaf build.

## 2026-11-12 Chapter 5 post-migration polish

The final uninterrupted source-aware release gate passed all 71 tests, 132
immutable import-source blob checks, 11 additional migration-source checks,
the independent frozen-asset checks, and all historical advisor, author,
voice, display, appendix, dependency, and structure controls. The 23 added
tests cover the polish and source-locked derivative overrides. No prior
migration record or scientific asset was rewritten to obtain a passing gate.

Accepted artifact: `build/release-20261112T053327Z/main.pdf`, 189 US-Letter
pages, 3,987,301 bytes, SHA-256
`dbe16ce5173c12886203fbd982e461e606620d6a96fbc849a9d15a48488b5fa7`.
The final log has ten underfull and zero overfull boxes, with no blocking
reference, citation, label, rerun, or fatal diagnostic. All 32 fonts are
embedded, and none is Type 3. The PDF remains untagged.

Physical pages 12, 102, 107, 110, 120--122, 124--125, 128, 135,
166--168, 171--172, and 175--176 were inspected or compared bytewise with
identical already inspected renders. The compact table and all main results
figures are legible, proposition references resolve semantically, both
algorithms remain intact, and the moved Table E.2 fits cleanly. Proof ending
sentences were shortened without changing their arguments to remove isolated
continuation words at page breaks.

The mathematical display comparison found exactly one removed main-text
duplicate empirical-balance display, retained in the appendix derivation,
and no changed or added displayed equations. No scientific job, Gibbs
performance comparison, institutional approval, accessibility conformance,
or independent Overleaf build is claimed.

## 2026-11-11 verified integration and remote readback

Integration commit `fa584946e900cd0fff658c4ae549b4f98d6d4e79` has exactly
the recorded old-main and editorial-commit parents. Its tree is identical
to `fda33763a77317f3a9d9a9803c29f59d81236ce4`, so the rendered release is
reused rather than rebuilt without a manuscript change. The merged-tree
source-aware fast gate passed all 48 tests, 132 immutable import-source
checks, the additional migration source checks, historical controls and
structure validation. A fresh fetch verified GitHub main at the merge.
The publication fields in the source/import records were updated only
after that successful push/readback. This following documentation receipt
changes neither the manuscript nor the accepted PDF source inputs.

## 2026-11-11 Chapter 5 ECM/Gibbs migration release

The complete release gate passed with
`bash scripts/validate.sh --tier release --audit-root` against isolated
clones of all fixed research authorities. All 48 Python tests passed,
including 14 migration tests and five absolute-path regression tests.
The source audit rechecked 132 immutable import blobs and the migration
control checked 11 additional frozen-source records. All historical advisor,
author-comment, voice/style, appendix-essentiality, display, dependency,
research, and editorial controls passed. Structure checks cover 37 active
TeX files, 192 labels, six migration records, and 15 active graphics.

The accepted artifact is `build/release-20261112T043413Z/main.pdf`:
189 pages, 3,988,713 bytes, US Letter, PDF 1.7, SHA-256
`8ddddb4a241c68341d06ffb4054ca2f4c3727eb701ea389a72d2f98448235db0`.
The final log has ten underfull and zero overfull boxes and no blocking
citation, reference, duplicate-label, rerun, or fatal diagnostic. The
pre-existing caption/class compatibility and float-placement notices remain
nonblocking. All 32 fonts are embedded and no Type 3 font occurs.

Physical pages 120--123, 125--126, 171--173, and 176 were rendered and
inspected. Both short algorithms remain complete on one page, with their
headings attached. The two reflowed simulation figures have legible labels,
accurate captions and unchanged plotted values. Tables and pharmaceutical
comparisons match the authenticated ECM packet. Earlier inspection also
covered the labeled computational displays and Gaussian/GIG equations.

The base-R plot generator was run twice against hash-checked frozen compact
inputs; the PNG hashes reproduced exactly. No fit, reconstruction, tuning,
calibration, or random simulation was performed by that plotting step.
Five standard-library tests also passed on the corrected extension source,
including rejection of the reversed tilt sign; its main and supplement
compile to seven and four pages. The archived ECM C++ sign and audited
Gibbs canonical shift were already correct.

This validates the editorial migration, source records and rendered
artifact. It does not claim a full replay of the unavailable ignored
72,000-dataset archive, an empirical Gibbs comparison, an independent
Overleaf build, committee approval, or an accessibility-conformant filing
PDF. The current PDF remains untagged.

## 2026-11-10 plural voice and Figure 5.1 option validation

The voice validator now rejects first-person singular authorial prose and
third-person references to the dissertation student in active TeX. All 29 unit
tests and the complete fast gate passed. Extracted text from the rebuilt thesis
contains no first-person singular authorial statement; the remaining isolated
capital `I` tokens are mathematical indicators, identity matrices, interval
notation, indices, and the panel range A--I.

Chapter-tier validation rebuilt the complete 184-page dissertation. The PDF is
US Letter, PDF 1.7, and 4,181,366 bytes, with SHA-256
`84fbda3e97a81f3a248d6bece267aef4b69dd6f58b09ef12b5d00ac3e86c7eef`.
The log contains ten underfull and zero overfull boxes and no unresolved
citation or reference, duplicate label, rerun request, missing file, or fatal
TeX error.

`scripts/generate_mti_figure5_1_candidates.R` reproduced the six-page review
artifact at
`build/figure5-1-candidates/figure5_1_distribution_options.pdf`. The PDF is
landscape, PDF 1.5, 201,278 bytes, with embedded fonts. All six pages were
rendered and inspected. The endpoint table is legible, all density panels use
common scales within an option, and the interval boundaries agree with the
reported standardized endpoints. The author selected Option C. The generator
reproduced the installed PNG, and the revision and import ledgers agree with
its current SHA-256. Physical PDF page 104 was rendered and inspected after the
final type-size adjustment; the plot, endpoint labels, caption, and following
section heading are legible, with no clipping or collision. The selected
illustration changes no theorem, algorithm, simulation result, or application
result.

## 2026-11-10 final voice, exdqlm, and MTI revision release

Manuscript commit `c2e4855` implements the first-person-plural voice rule, the
original-versus-later `exdqlm` attribution boundary, the Chapter 5 theory
curation, and the final contextual prose pass. The response matrix in
`docs/final-voice-exdqlm-mti-response-matrix-20261110.json` closes all ten
requirements as `IMPLEMENTED_VALIDATED`.

Release validation passed with
`bash scripts/validate.sh --tier release --audit-root
/tmp/dissertation-final-audit-20261110.dZDYIO`. All 26 tests passed together
with the research-audit, editorial-audit, 116-item Bruno, 22-item
author-comment, final voice/style, manuscript-import, and structure controls.
The import validator rechecked 120 immutable source blobs; structure validation
covered 187 active labels, six migration records, and 15 active visual records.

The accepted ignored artifact is
`build/release-20261111T021858Z/main.pdf`: 184 US-Letter pages, 4,139,664
bytes, PDF 1.7, SHA-256
`82ec659b5f1378cc4646b3763c14f53cc1f03e720e4f0b1865377d8a3d11846d`.
It is searchable and unencrypted. All 32 fonts are embedded and no Type 3 font
occurs. The final log contains ten underfull and zero overfull boxes and no
unresolved citation or reference, duplicate label, rerun request, missing
file, or fatal TeX error.

Extracted-PDF scans found no first-person singular attribution, targeted
formulaic phrase, obsolete MTI label, or use of *law* in place of
*distribution*. Remaining uses of software and computational terminology name
specific package functions, compiled operations, fitted models, or empirical
comparisons. Physical pages 9--12, 16, 43--44, 109--110, 133, and 169--170
were extracted or rendered and inspected; no clipping, collision, malformed
glyph, unreadable display, or abnormal break was found.

This validates the local source and artifact. It does not represent committee
approval, an accessibility-conformant filing PDF, an independent Overleaf
compilation, or material-specific reuse permission.

## 2026-11-10 final author-style revision release

Manuscript commit `d076051b4ba1e4dee391aad882cb9fb4453352e9` implements the
author's final prose and terminology decisions. The revision preserves models,
estimands, assumptions, numerical results, proofs, citations, figures, and
source authorities. The abstract contains 323 words.

Release validation passed with
`bash scripts/validate.sh --tier release --audit-root
/tmp/bruno-complete-audit.xDFvN4`. All 20 tests passed together with the
research-audit, editorial-audit, 116-item Bruno control, 22-item author-comment
control, manuscript-import, and structure validators. The import validator
rechecked 120 immutable source blobs and all 108 cited keys; structure
validation covered 192 active labels and 15 active visual records.

The accepted ignored artifact is
`build/release-20261110T102200Z/main.pdf`: 186 US-Letter pages, 4,146,465
bytes, PDF 1.7, SHA-256
`89855c527c712777cdc92dd0671a41d7076c275e5af57150ecd09c836cd81e1b`.
The PDF is searchable and unencrypted. All 32 fonts are embedded and no Type 3
font occurs. The final log contains 11 underfull and zero overfull boxes and no
unresolved citation or reference, duplicate label, rerun request, missing
file, or fatal TeX error.

Extracted-PDF scans found no targeted promotional or formulaic phrases,
source-audit narration, third-person self-attribution, obsolete
composite-posterior terminology, or use of *law* in place of *distribution*.
The approved bounded disclosure in the acknowledgments is the only
reader-facing reference to AI-assisted tools.

Physical pages 9, 72, 101, 102, 130, 140, 152, 155, and 165 were rendered and
inspected. No clipping, collision, unreadable content, malformed glyph, or
abnormal page break was found. This validates the local source and artifact;
it does not represent committee approval, an accessibility-conformant filing
PDF, or an independent Overleaf compilation.

## 2026-11-10 final readability polish release

The bounded pass recorded in `docs/final-readability-polish-20261110.md`
reviewed the complete active manuscript against the academic-writing profile.
Structural comparison found no change to citation keys, labels, graphic or
input dependencies, or numerical results. One Chapter 3 table reference was
added to connect an empirical paragraph to its display. Extracted-text scans
found no stock promotional phrasing, engineering or machine-learning framing,
drafting markers, or internal workflow language in the scientific exposition.
The only AI terminology is the approved disclosure in the acknowledgments.

Fast and release validation passed with
`bash scripts/validate.sh --tier release --audit-root
/tmp/bruno-complete-audit.xDFvN4`. The accepted ignored artifact is
`build/release-20261110T084508Z/main.pdf`: 186 US-Letter pages, 4,148,801
bytes, PDF 1.7, SHA-256
`2526bcedfbd154f815217fa188d66eda0110516e5f2cabf3e6d1ea57e3f896aa`.
The final abstract body is 347 words.

The log contains 12 underfull and zero overfull boxes and no unresolved
citations or references, duplicate labels, rerun request, missing file, or
fatal TeX error. All 32 fonts are embedded and no Type 3 font occurs. The PDF
is searchable, unencrypted, and untagged. Physical pages 9, 12, 14, 38, 71,
99, 102, 133, and 140 were rendered and inspected; no clipping, collision,
unreadable content, malformed glyph, or abnormal page break was found.

This validates the local source and artifact. It does not represent committee
approval, an accessibility-conformant filing PDF, an independent Overleaf
compilation, or a push or merge to `main`.

## 2026-11-10 author-comments revision release

The 22-item response specification in
`docs/author-comments-response-matrix-20261110.json` is complete: every item is
`IMPLEMENTED_VALIDATED`, has an explicit manuscript or documentation target,
and records its validation evidence. The strict control passed with
`python3.11 scripts/validate_author_comments_revision.py --require-complete`.
The revision preserves the fixed source authorities and the earlier 116-item
Bruno response record, including the single documented `B5-058` deferral.

Release validation passed with
`bash scripts/validate.sh --tier release --audit-root
/tmp/bruno-complete-audit.xDFvN4`. It rechecked 120 immutable source blobs, 35
display records (33 `KEEP`, two `OMIT`), 192 active labels, and 250 unique
imported labels. The accepted ignored artifact is
`build/release-20261110T082403Z/main.pdf`: 186 US-Letter pages, 4,149,323
bytes, PDF 1.7, SHA-256
`1e6cdde2f15ac3667f7af001309063751341bc9d32e8d71a956b96edc172508c`.
The final abstract body is 347 words.

The final log contains 12 underfull and zero overfull boxes and no unresolved
citations or references, duplicate labels, rerun request, missing file, or
fatal TeX error. All 32 reported fonts are embedded and no Type 3 font occurs.
The PDF is searchable, unencrypted, and untagged. Metadata retains the approved
title, Jose Antonio Aguirre Perez de Leon as author, and Statistical Science as
subject.

Physical pages 9, 10, 12, 15, 32, 39, 44, 70, 91, 98, 132, 134--136, and 162
were rendered from the release artifact and inspected. These pages cover the
abstract, contribution and disclosure passages, the revised hydrology,
software, Q--DESN, PriceFM, synthesis, MTI, and Appendix D material. No
clipping, collision, malformed glyph, broken display, stranded heading, split
caption, or unreadable table was found. The page-number text on physical page
135 was also confirmed as 123 by direct PDF extraction.

This validates the local source and artifact. It does not represent committee
approval, an accessibility-conformant filing PDF, an independent Overleaf
compilation, or a push or merge to `main`.

## 2026-11-09 post-Bruno final polish release

The bounded pass recorded in `docs/post-bruno-final-polish-20261109.md` was
validated from manuscript commit
`d5f634aa0abff98f59a5ed920057ff37d752365e`. The release tier passed all 19
tests and rechecked nine research sources, 31 claim-evidence records, 120
immutable source blobs, 108 cited keys, 193 active labels, six migration
records, and 15 active visual records. The revision ledger and appendix
essentiality map agree with the edited derivatives.

The accepted ignored artifact is
`build/release-20261110T010745Z/main.pdf`: 184 US-Letter pages, 4,143,945
bytes, PDF 1.7, SHA-256
`5cae23dfc0b9a9072d5ddc4089d6fe8694e7deab0b39a373b1352e899a75ec38`.
Its metadata gives the approved dissertation title, Jose Antonio Aguirre Perez
de Leon as author, and Statistical Science as subject. The PDF is searchable,
unencrypted, and untagged. All 32 fonts are embedded, with no Type 3 font.

The final log contains 12 underfull and zero overfull boxes and no unresolved
citations or references, duplicate labels, rerun request, missing file, or
fatal TeX error. Structural-token comparison found no citation, label, input,
or figure change; the only reference-token changes correct the compiled chapter
order. No empirical result or parameter value changed. Extracted-text scans
found no drafting marker, internal revision vocabulary, generic promotional
claim, or artificial-intelligence framing outside the approved disclosure.

Physical pages 10, 27, 52, 69, 73, 83, 85, 86, 106, 118, 126, 138, 139, and
163 were rendered from the release and matched the inspected build pixel for
pixel. Direct review found no clipping, collision, unreadable display, abnormal
margin, or stranded heading. This validates the local source and artifact; it
does not represent committee approval, an accessibility-conformant filing PDF,
an independent Overleaf compilation, or a push or merge to `main`.

## 2026-11-09 Bruno detailed-review implementation release

This release implements the 116-item response specification in
`docs/bruno-revision-integration-plan-20261109.md`. Chapter 4 is revised only
through Bruno Sans\'o's stated Section 4.4 review boundary. Chapter 5 now
presents a definition-to-evidence sequence: fixed-content interval class,
antecedent residual-product criterion, retained-mean characterization, MTI
family, empirical balance, fixed-target generalized update, separate
Dirichlet-process content model, calibrated tolerance action, independent
validation, application, proposed extensions, and limitations. Appendix E
contains the proofs, profile identity, calibration record, and conditional
calculations needed to support that sequence and is 1,767 words.

The response matrix closes 115 items with validation evidence and records one
nonblocking deferral, `B5-058`, pending identification of the possible
additional comparator in the handwriting. No comparator was inferred. The
revision ledger and appendix essentiality map bind the edited derivatives to
manuscript commit `967dcaa60f6ab217c6138d8086e3bc9e426b2620`, RQR-GIBBS
authority commit `4223c6a3a44f376255bacdca91db71cdf4f3afde`, and
MTI-EXTENSIONS authority commit
`f345d946aa5a81b94795838bec58d874a0fdd0c9`.

Fast, chapter, and release validation pass all 19 tests. The release rechecks
nine research sources, 31 claim-evidence records, four chapter manifests, nine
source documents, 96 section dispositions, 102 import records, 120 immutable
source blobs, 18 current-source projections, 108 cited keys, 193 active
labels, six migration records, and 15 active visual records. The Bruno control
validator accounts for all 116 response items.

The accepted ignored artifact is
`build/release-20261110T004025Z/main.pdf`: 184 US-Letter pages, 4,144,577
bytes, PDF 1.7, SHA-256
`379e6436ef1f27d77d1e183eae9a89c4b4d54585f014a10c83933d7c1c60661e`.
All 32 reported fonts are embedded and no Type 3 font occurs. The PDF is
searchable, unencrypted, and untagged. Metadata gives the approved title, Jose
Antonio Aguirre Perez de Leon as author, and Statistical Science as subject.
The final log contains 12 underfull and zero overfull boxes and no unresolved
citation, reference, duplicate-label, missing-file, rerun, or fatal diagnostic.

Physical pages 9--16, 100--137, and 163--174 were rendered from the release
artifact and inspected; this covers every page in the changed front matter and
contribution opening, Chapter 5, the revised synthesis region, and Appendix E.
No clipping, collision, malformed glyph, broken display, stranded heading,
split caption, or unreadable table was found. Extracted text contains no
drafting marker, prompt, collaboration-tool name, internal workflow language,
submission warning, or generic promotional claim in dissertation prose. The
approved limited-use AI statement is the only intentional AI reference.

This record validates the local source and fixed-source provenance. It does
not represent committee approval, an independent Overleaf compilation, a
tagged accessibility-conformant filing PDF, or a push or merge to `main`.

## 2026-11-09 final academic-style polish release

This release applies the bounded intervention in
`docs/final-academic-style-polish-20261109.md`. It replaces residual
tutorial-like and leaderboard-style wording with object-centered statistical
prose while preserving every numerical token and every citation,
cross-reference, label, input, and figure token in the edited chapters. No
research source, computation, result, equation, display, bibliography entry,
or appendix content changed.

The release tier passed all 19 tests. It reconciled nine research sources and
31 claim-evidence records; validated 29 editorial issues, 35 display decisions,
and 11 bibliography groups; checked four chapter manifests, nine source
documents, 96 section dispositions, 102 import records, 120 immutable source
blobs, and 18 current-source projections; resolved all 108 cited keys; and
validated 37 active TeX files, 189 labels, six migration records, and 15 active
visual records.

The accepted ignored artifact is
`build/release-20261109T230953Z/main.pdf`: 183 US-Letter pages, 4,136,754
bytes, PDF 1.7, SHA-256
`5cc16fe050e59b733e86d9d57051e0645cdce63b2320464cfe6a814e890e7599`.
All fonts are embedded and no Type 3 font occurs. The PDF is searchable,
unencrypted, and untagged. Its metadata gives the approved title, Jose Antonio
Aguirre Perez de Leon as author, and Statistical Science as subject. The final
log has 12 underfull-box notices, zero overfull boxes, and zero blocking
citation, reference, duplicate-label, missing-file, or fatal diagnostics.

Physical pages 34, 57, 63, 66, 71, 86, 98, 103, and 134 were rendered and
inspected. Direct review found no clipping, collision, malformed glyph,
abnormal margin, or unreadable material. The shorter sparse-regression heading
removed the only visible spacing defect introduced by the edited region.
Extracted-text scans found no drafting markers, collaboration-tool names,
internal workflow language, or generic promotional claims. The approved
AI-assistance statement is the only intentional disclosure of that support.

This record validates the local committee-copy source and its fixed-source
provenance. It does not represent Bruno Sansó's still-unavailable detailed
Chapter 4 annotation, committee approval, an independently compiled Overleaf
artifact, or a tagged accessibility-conformant filing PDF.

## 2026-11-09 advisor-revision release

This release implements the received advisor comments as a coordinated
dissertation revision rather than as isolated copy edits.  The visible chapter
order is now the introduction, the hydrological application, the software and
computational chapter, Q--DESN, MTI, and the synthesis.  The hydrological
chapter and its technical appendix are reconciled to the fixed Corrected-3
source; the software chapter removes repeated exposition and centers the
statistical models and computations; the introduction and synthesis state the
four contributions in their literature and inferential contexts; and the
Q--DESN and MTI chapters now distinguish established results, empirical
evidence, and work still under development.  Collaborator attribution and the
limited-use AI disclosure are centralized in the acknowledgments.  Bruno
Sansó's detailed Chapter 4 annotation remains explicitly pending because it
had not been received at the time of this release.

The release tier passed all 19 tests against fresh fixed-source audit clones.
It reconciled nine research sources and 31 claim-evidence records; validated
29 editorial issues, 35 displays (33 retained and two intentionally omitted),
and 11 bibliography groups; checked four chapter manifests, nine source
documents, 96 section dispositions, 102 imported records, 120 immutable source
blobs, and 18 current-source projections; resolved all 108 cited keys; and
validated 37 active TeX files, 189 labels, six migration records, and 15
graphics.  The final log contains 16 underfull-box notices, no overfull boxes,
and no blocking citation, reference, label, file, or fatal diagnostics.

The accepted ignored artifact is
`build/release-20261109T223449Z/main.pdf`: 184 US-Letter pages, 4,138,414
bytes, PDF 1.7, SHA-256
`ad828733628d0c1693f76ad3e845b501aed0ef278b8977e7a2321838085f6b53`.
All reported fonts are embedded and no Type 3 font occurs.  The file is
searchable, unencrypted, and untagged.  Its metadata gives the approved
dissertation title, the author as Jose Antonio Aguirre Perez de Leon, and the
subject as Statistical Science.

Rendered review included the abstract and acknowledgment transition, the
revised MTI opening, and the synthesis opening and comparison table.  Direct
inspection found no clipping, collision, malformed glyph, abnormal margin, or
unreadable display.  A complete extracted-text scan found no drafting
markers, prompts, collaboration-tool names, internal workflow language, or
submission warnings.  The sole artificial-intelligence reference is the
approved disclosure of limited assistance and author verification.

This record validates the local source, its fixed-source provenance, and the
compiled committee copy.  It does not represent the missing detailed Chapter
4 annotation, committee approval, an independently compiled Overleaf artifact,
or a tagged accessibility-conformant filing PDF.

## 2026-11-07 committee-copy finalization release

The committee-copy release implements the six approved actions: evidence-bounded
contribution attribution, scholarly-name correction, chapter-level
prior-dissemination notices, abstract compression, concise figure/table list
entries, and full technical and rendered validation. The acknowledgment names
all documented collaborators and records only roles supported by the source
record. It deliberately leaves individual task allocations unstated where the
manuscripts do not provide them.

The abstract contains 333 words. The 23 figure entries and 20 table entries
retain their complete body captions but now have concise optional list
captions. Each global list occupies two physical pages; the baseline lists
occupied eight and five. The four research-chapter openings identify their
associated manuscript or preprint and render Antonio de Leon and Bruno Sansó
consistently.

The release tier passed 19 tests; reconciled nine research sources and 31
claim-evidence records; validated 55 displays and 11 bibliography groups;
checked four chapter manifests, nine source documents, 96 section
dispositions, 102 imported records, six current-source projections, and 108
immutable source blobs; resolved all 119 cited keys; and validated 38 active
TeX files, 216 unique labels, six migration records, and 24 active visuals.

The accepted ignored artifact is
`build/release-20261107T062045Z/main.pdf`: 221 US-Letter pages, 15,695,810
bytes, PDF 1.7, SHA-256
`941825216957c896f0c15b1dfebeb1432fde83c69ba1ed657a09af20187a7fb2`.
The final log has 26 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All 24 font
rows are embedded and no Type 3 font occurs. The PDF is searchable,
unencrypted, and untagged.

Physical pages 1--14, 27, 71, 109, 137, 172, 184, 210, and 221 were included in
the rendered-review set. They cover the title and copyright leaves, contents
boundary, both pages of both global lists, both abstract pages, both
acknowledgment pages, every research-chapter opening, the synthesis and
appendix openings, and the bibliography endpoints. Direct inspection found no
clipping, collision, malformed glyph, abnormal margin, or unreadable material.
Extracted-text scans found no collaboration-tool names, prompts,
artificial-intelligence terminology, or drafting instructions in the compiled
dissertation.

This release validates the local committee copy and its fixed-source
provenance. It does not establish committee approval, material-specific reuse
permission, an independently compiled Overleaf artifact, or a tagged
accessibility-conformant filing PDF.

## 2026-11-07 final appendix-curation release

The five technical appendices were reconstructed from the approved
essentiality plan and the current research chapters. Their numbered-page span
is 170--195: Appendix A occupies 170--171, B occupies 172--174, C occupies
175--176, D occupies 177--185, and E occupies 186--195. The sequence therefore
contains 26 pages, compared with 52 in the preceding 253-page release. The
complete dissertation now contains 227 pages.

The appendix display set contains only the Q--DESN sensitivity summary,
PriceFM fold design, and MTI calibrated-policy table. All inactive appendix
displays retain implemented recovery records. The strengthened structural
validator rejects a deactivated unit that remains active. The fast gate passed
19 tests; reconciled nine research sources and 31 claim-evidence records;
validated 55 current displays and 11 bibliography groups; checked four chapter
manifests, nine source documents, 96 section dispositions, 102 imported
records, and six current-source projections; resolved all 116 cited keys; and
validated 37 active TeX files, 216 unique labels, six migration records, and 24
visual records.

The accepted ignored artifact is
`build/release-20261107T051553Z/main.pdf`: 227 US-Letter pages, 15,714,474
bytes, PDF 1.7, SHA-256
`505d326622ae657615cde95e42e7387b7732737d1f9be3ba120cb506ebe42c66`.
The final log has 24 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All 24
reported fonts are embedded and no Type 3 font occurs. The file is searchable,
unencrypted, and untagged.

Physical PDF pages 191--198, 204--207, 211, 216, and 217 were sampled for
rendered review. These pages cover every appendix opening and ending, the
Q--DESN sensitivity and PriceFM tables, representative proof and computation
pages, and the bibliography transition. Direct inspection found no clipping,
collision, malformed glyph, stranded heading, one-line spill page, or
unreadable display. An extracted-text scan found no drafting markers,
collaboration-tool names, artificial-intelligence terminology, prompts, or
production instructions.

This release validates the local source, provenance, and rendering. It does
not rerun research computation, establish reuse permission, produce a tagged
accessibility-conformant filing PDF, or verify an Overleaf pull and compile.

## 2026-11-06 QDESN authority-refresh release

The refreshed QDESN source was inspected and compiled in a fresh isolated
clone at `aa613b056b054edd9347eeb4739bd4bce0c92818`. The 38-page main article
and 31-page supplement compiled under TeX Live 2018 with no unresolved
citations or references. Source hashes, the authority transition, unchanged
research-source checks, and the frozen Chapter 3 guards are recorded in
`docs/source-refresh-20261106.json`.

The dissertation gate passed all 18 tests; rechecked 108 immutable source
blobs, including the six current-projection records; reconciled nine research
sources and 31 claim-evidence records; retained 54 active displays; checked four
manuscript-import manifests with 102 imported records; resolved all 116 cited
keys; and validated 43 active TeX files, 258 unique labels, six migration
records, and 28 active visuals. Extracted-text searches found none of the
superseded GloFAS coverage counts, old PriceFM win counts, or the old PriceFM
aggregate result in the active PDF. The current score, source-count, and fold
claims occur consistently in Chapter 4, Appendix D, the abstract, and the
synthesis.

The accepted ignored artifact is
`build/release-20261107T042021Z/main.pdf`: 253 US-Letter pages, 16,235,653
bytes, PDF 1.7, SHA-256
`920f729693533463e1852f76f574232006a78cf64034236ca11ce4294c60ed4c`.
The final log has 25 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All reported
fonts are embedded, no Type 3 font occurs, and the file is searchable,
unencrypted, and untagged.

Physical PDF pages 137, 139, 142, 220, and 222 were rasterized from the final
artifact. Direct inspection confirmed the GloFAS target and score prose, the
plot-only issued-forecast display with its native thesis caption, the PriceFM
fold table, and the Appendix D model and moment details. No clipping,
collision, duplicate caption, malformed glyph, stranded heading, or unreadable
display was found.

This release validates the local source and rendering. It does not establish
material-specific reuse permission, an accessible tagged filing PDF, or a
successful Overleaf pull and build.

## 2026-10-28 committee-facing copy release

The reader-facing cleanup was validated with the chapter gate and a fresh
timestamped build. All 18 tests passed; the research, editorial, manuscript-
import, and active-structure validators passed; all 116 cited keys resolved;
and the active graph contains 42 TeX files, 257 labels, six migration records,
and 30 visual records. The one-file reduction is the intentionally inactive
optional acknowledgment source.

The accepted ignored artifact is
`build/release-20261029T003603Z/main.pdf`: 253 US-Letter pages, 16,490,993
bytes, PDF 1.7, SHA-256
`9e66646575830c2c363dba98f5602dcec87658bfd6ec01d132d7558fdb0e0149`.
The final log has 25 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All 32 font
rows are embedded, no Type 3 font occurs, and the file is searchable and
unencrypted. Its title, author, and subject metadata identify the dissertation
without a draft label. The PDF remains untagged.

A complete extracted-text scan found no instance of the targeted starter
banner, submission warning, TODO/placeholder language, internal validation or
migration terms, or collaboration-tool names. The sole match for `repository`
is a cited NOAA URL and is not production language. Physical pages 1, 2, 21,
and 23 were rasterized at 150 dpi. Direct inspection confirmed the official
unsigned approval wording and natural line spacing for the long candidate
name, the copyright notice, the abstract header, and the direct transition from
the abstract to Chapter 1. There is no empty or instructional acknowledgment
page and no clipping, collision, malformed glyph, or missing material.

This is a committee-facing release, not proof of committee approval or filing
acceptance. Signatures, final contribution/reuse acknowledgments and
permissions, and WCAG 2.1 AA validation of a tagged filing PDF remain separate
requirements.

## 2026-10-28 dissertation-title and copyright release

The author-selected dissertation title and copyright notice were validated in
a fresh timestamped release directory. The release used disposable
no-checkout clones of the five explicitly authorized source repositories for
immutable-blob verification; it did not fetch, switch, build, or modify an
original research working tree. The gate passed all 18 tests, rechecked all
102 imported Git blobs, resolved all 116 cited keys, and retained the
validated graph of 43 active TeX files, 257 active labels, six migration
records, and 30 active visual records.

The accepted ignored artifact is
`build/release-20261029T001526Z/main.pdf`: 254 US-Letter pages, 16,491,932
bytes, PDF 1.7, SHA-256
`9ef215b006fe4c845b9e1941e04c39258f6d9374d3d1ac99b343d4e65c1722c8`.
The final log has 25 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All 32 font
rows are embedded and no Type 3 font occurs. The PDF is searchable,
unencrypted, and untagged.

Physical PDF pages 1, 2, and 21 were extracted and rasterized at 150 dpi.
Direct inspection confirmed the complete three-line title, the Statistical
Science degree field, the official candidate name, the centered copyright
notice, and the matching abstract header. Text, rules, spacing, margins, and
glyphs are legible, with no clipping or collision. Page ii remains counted
and unnumbered. The title page still states that dissertation approval is
unresolved; the copyright notice does not assert optional registration.

This release validates local source and rendering. It does not establish
dissertation approval, signatures, reuse permission, contribution
acknowledgments, an accessible tagged filing PDF, or a successful Overleaf
pull and build.

## 2026-10-28 Fall 2026 filing-metadata release

The Fall 2026 date and dean update was validated from a fresh timestamped
release directory. Because the earlier temporary audit-root record no longer
contained usable repositories, the release used fresh temporary no-checkout
clones of the five explicitly authorized source repositories and removed them
after validation. No original research working tree was fetched, checked out,
or changed. The gate passed all 18 tests, rechecked all 102 immutable imported
Git blobs, resolved all 116 cited keys, and retained the validated graph of 43
active TeX files, 257 active labels, six migration records, and 30 active
visual records.

The accepted ignored artifact is
`build/release-20261028T193327Z/main.pdf`: 254 US-Letter pages, 16,491,675
bytes, PDF 1.7, SHA-256
`b46b49ed32b6d5f70e4caf44695cf1181b0e0f952dfdf6d3e088f3f57db91672`.
The final log has 25 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. All 32 font
rows are embedded and no Type 3 font occurs. The PDF remains untagged.

The title page was extracted and rasterized at 150 dpi. Direct inspection
confirmed `December 2026`, Donald Smith, the exact two-line title `Interim Vice
Provost and Dean of Graduate Studies`, the official candidate name, and the
four-member committee block. Text, rules, spacing, margins, and the draft
notice are legible without clipping or collision. The exact dissertation title
remains an explicit placeholder, and the page does not assert dissertation
approval. The blank copyright leaf remains an allowed author choice.

Private email contents, student identifiers, addresses, signatures, and
administrative attachments were not added to the repository. This release
validates the local source and rendering; it does not supply the missing title,
committee approval/signatures, reuse/contribution acknowledgments, a
candidate-specific MyUCSC degree-field comparison, an Overleaf build, or an
accessible tagged filing PDF.

## 2026-10-28 approved-committee metadata release

The Dissertation Reading Committee metadata update was validated from a fresh
timestamped release directory against the retained current-source audit
clones. The gate passed all 18 tests, rechecked all 102 immutable imported Git
blobs, resolved all 116 cited keys, and retained the validated graph of 43
active TeX files, 257 active labels, six migration records, and 30 active
visual records.

The accepted ignored artifact is
`build/release-20261028T192313Z/main.pdf`: 254 US-Letter pages, 16,491,666
bytes, PDF 1.7, SHA-256
`00b19e103360973e89ab490fdc7dae7849c6078fe0c9c269d50332f55cbeb2cf`.
The final log has 25 underfull-box notices, zero overfull boxes, and zero
blocking citation, reference, label, file, or fatal diagnostics. The PDF
remains searchable, unencrypted, and untagged.

The title page was extracted and rasterized at 150 dpi. Direct inspection
confirmed the official long candidate name and the committee block: Raquel
Prado, Chair; Bruno Sansó; Paul Parker; and Athanasios Kottas. The accent,
signature rules, margins, line spacing, and unresolved-field notice are
legible, with no clipping or collision. The page identifies an approved
Dissertation Reading Committee but does not assert that the dissertation has
been approved. The title, conferral date, dean fields, and signatures remain
explicit placeholders.

The private administrative messages and nomination attachment used to verify
the committee were not copied into the repository. This release records only
the approved names, role, approval dates, and the boundary between committee
appointment and dissertation approval.

## 2026-10-28 final comprehensive polish release

The final dissertation polish was validated from a new timestamped output
directory with the release tier and the retained five-clone current-source
audit root. The public record omits that machine-local path. The gate passed
18 unit tests; reconciled eight research sources, 30 claim-evidence records,
29 historical editorial issues, 102 display decisions, and 11 bibliography
groups; checked four chapter manifests, nine source documents, and 96 section
dispositions; and rechecked all 102 imported records against their immutable
Git blobs. It resolved all 116 cited keys and covered 43 active TeX files, 257
unique active labels, six migration records, and 30 active visual records.

The accepted ignored artifact is
`build/release-20261028T190946Z/main.pdf`: 254 US-Letter pages, 16,491,650
bytes, PDF 1.7, SHA-256
`28898586b38c3db7ccc4c16d88fd846bdb0578aef0f3fe0fa9bb5d679e1300e7`.
The title metadata retains the unresolved placeholder and the official author
field remains `Jose Antonio Aguirre Perez de Leon`. The PDF is searchable,
unencrypted, and untagged.

The final log has zero unresolved citations or references, multiply defined or
unstable labels, missing files, overfull boxes, fatal errors, or emergency
stops. It contains 25 underfull-box notices and the documented legacy-class
caption warning. All 32 reported font rows are embedded and no Type 3 font is
present.

The research chapters begin on physical pages 36, 80, 118, and 145; Chapter 6
begins on physical page 180. Appendices A--E begin on physical pages 192, 196,
202, 205, and 226 and occupy numbered pages 169--220, exactly 52 pages. The
bibliography begins on physical page 244 and ends on page 254. Twenty-one
release pages covering the title/front matter, every chapter opening and
ending, the revised Chapter 3 exAL display, every appendix opening, the
bibliography opening, and the last page were rasterized. Their pixels match
the corresponding chapter-tier review images exactly. Direct inspection and
PDF word-coordinate checks found no clipping, collision, missing glyph,
stranded heading, margin violation, or unreadable display.

This release validates the bounded organizational and prose revision. It does
not establish filing readiness, material-specific reuse permission, granular
candidate/coauthor roles, an accessible tagged PDF, or a successful Overleaf
pull and build. No research repository was changed and no research
computation was rerun.

## 2026-10-28 essential-appendix release

The approved essential-appendix revision was validated from a fresh,
timestamped output directory with:

```text
bash scripts/validate.sh --tier release --audit-root /PATH/TO/IMMUTABLE/AUDIT-CHECKOUTS
```

The public record omits the disposable machine-local audit path. Two intact
local Git histories and three disposable no-checkout verification clones
supplied the fixed historical objects without modifying any research working
tree. The gate passed 18 unit tests; reconciled eight sources, 30 evidence
records, 29 prioritized editorial issues, 102 historical display decisions,
and 11 bibliography groups; and rechecked all 102 imported records against
their immutable source Git blobs. Structure validation covered 43 active TeX
files, including two compiler-resolved macro inputs, 257 unique active labels,
six migration records, 30 active graphic or visual records, and all 116 cited
keys.

The accepted ignored artifact is
`build/release-20261028T064248Z/main.pdf`: 261 US-Letter pages, PDF 1.7,
16,502,013 bytes, SHA-256
`19ffa613857ba95d95e905e6c7782abb0d35321f434ee449ee8f94cf9ff14e1f`.
The final log has no unresolved citations or references, duplicate or unstable
labels, missing files, overfull boxes, fatal errors, or emergency stops.
Twenty-five underfull-box notices remain as benign line-breaking diagnostics.
All 32 reported font rows are embedded and no Type 3 font occurs. The PDF is
searchable but untagged.

The final appendix sequence occupies numbered pages 175--226: Appendix A,
175--178; Appendix B, 179--184; Appendix C, 185--187; Appendix D, 188--208;
and Appendix E, 209--226. This is 52 appendix pages, down from 204 in the
accepted 414-page baseline. The full dissertation is 153 pages shorter; 152
of those pages come from the selective appendix revision and one from final
bibliography reflow. No smaller type, margin reduction, or content-obscuring
layout was used.

Rendered review sampled physical PDF pages 199, 209, 212, 220, 231, 233, 243,
250, and 251. These cover the Appendix A, C, D, and E openings; a retained
Q--DESN specification table; a retained calibration figure; the calibrated
MTI policy table; the end of the proposed-extension discussion; and the
bibliography transition. Earlier chapter-gate inspections also covered the
Appendix B opening, Appendix C algorithms, all retained Appendix D and E
display classes, and the relevant chapter bridges. The sampled pages show no
clipping, collision, margin breach, illegible table, stranded continuation,
or malformed appendix transition. A PDF text scan found none of the internal
revision phrases prohibited by the plan in the reader-facing document.

This release validates the selected technical record and its provenance. It
does not assert a tagged-accessibility result, material-specific reuse
permission, committee approval, filing readiness, a research recomputation,
or an independently inspected Overleaf build. Push, merge, and Overleaf pull
remain separate handoffs.

## 2026-10-26 current-source refresh release

The manuscript-first current-source refresh was validated from a fresh
timestamped output directory with:

```text
bash scripts/validate.sh --tier release --audit-root /PATH/TO/IMMUTABLE/AUDIT-CLONES
```

The public record omits the machine-local audit path. The gate passed 10 unit
tests; reconciled eight sources, 30 claim records, 29 editorial issues, 102
active displays, and 11 bibliography groups; rechecked all 102 immutable
baseline Git blobs; resolved 83 active TeX files, 490 unique active labels, six
appendix migrations, 47 active visuals, and all 121 cited keys; and confirmed
that no authentication secret or absolute local source path entered the public
projection.

The accepted ignored build artifact is
`build/release-20261027T005737Z/main.pdf`: 439 US-Letter pages, PDF 1.7,
20,511,580 bytes, SHA-256
`92e4c36c451ecfceca2e0674e7d904f40f9b63e863f5799ba4b310dc262391d1`.
Its final log has zero unresolved citations or references, duplicate or
unstable labels, missing files, PDF-version inclusion warnings, oversized
floats, overfull boxes, fatal errors, or emergency stops. Thirty underfull-box
notices remain as benign line-breaking diagnostics. All 52 font records are
embedded; no Type 3 font remains. The PDF is searchable but untagged.

The clean build initially exposed tall Q--DESN appendix tables, crowded MTI
sensitivity headers, and a Type 3 DejaVuSans font inside the current PriceFM
regional-comparison PDF. The refresh script now converts only those tall
tables to page-breaking `longtable` displays, retains their complete captions
on the first page and short continuation headers thereafter, adjusts table
padding and header line breaks without changing values, and creates a recorded
Ghostscript `NoOutputFonts` rendering derivative of the PriceFM figure. The
immutable copied source asset remains available. Source and derivative have the
same 468 by 518.4 point page and were visually compared; plotted data, labels,
caption, and claim are unchanged.

Rendered review covered the title/front matter; Chapter 4 and 5 openings; the
principal GloFAS figure; Appendix D and E openings; first and continuation pages
of the multiquantile score, recursive-policy, variational, and recovery tables;
both MTI partition-sensitivity tables; the PriceFM source/derivative pair; and
the final bibliography page. The sampled pages showed no clipping, collision,
margin breach, stranded continuation caption, or illegible evidence display.

This validation establishes current-source integration and local rendering,
not computational reruns, coauthor or publisher reuse permission, committee
approval, filing readiness, a tagged-accessibility claim, or an independently
inspected Overleaf build. The working title and administrative metadata remain
unresolved. GitHub push and Overleaf pull are separate handoffs.

Performed 2026-09-15 in a Linux container. This is technical verification of
this starter, not a verified Overleaf run or institutional approval.

## Actual build

- A fresh copy containing source files only was compiled with
  `bash scripts/build.sh`, which invokes pdfLaTeX/BibTeX through latexmk.
- pdfTeX 3.141592653-2.6-1.40.25, TeX Live 2023/Debian;
  LaTeX2e 2023-11-01 patch 1; latexmk 4.83 (2024-01-31).
- Exit 0. Output: 20 pages. No undefined citations/references, duplicate
  labels/destinations, overfull or underfull boxes in the final LaTeX log.
- One documented package warning remains: caption does not recognize this
  legacy class and uses standard defaults. The project explicitly sets its
  caption size/alignment; the actual rendered captions were checked.
- Initial build defects (legacy setspace current-size hook and natbib's
  expected newblock definition) were repaired in the preamble. Original
  vendor class/size files remain byte-identical to the pinned upstream.

## Actual PDF checks

- Every page is US Letter (612 x 792 PDF points), portrait.
- Title and blank second page are counted i/ii with no visible numbers.
  Contents start iii; front matter ends viii; chapter 1 starts Arabic 1 on
  PDF page 9. Appendix A is Arabic 10-11; final bibliography is Arabic 12.
- All 18 visible page numbers are centred at x = 306 PDF points. Minimum
  lower edge clearance is 0.910 inches, exceeding 0.75 inches.
- Layout settings: left 1.50, right 1.25, top 1.30, bottom 1.35 inches.
  The vertical allowance was added after measured glyph bounds reached
  beyond the minimum-margin envelope. Final extracted text bounds stay
  within left >=1.5 and other margins >=1.25 inches (0.6-point tolerance).
  Figure and table placement were also visually inspected.
- Body size is 12 TeX points (about 11.96 PDF points). The double-spaced
  baseline is 23.99748 TeX points; the median measured PDF baseline is
  23.908 PDF points across 29 samples. TeX points and
  PDF points use slightly different inch conversions.
- Seven fonts are embedded Type 1 fonts. Ordinary footnote/caption/table
  text remains 12 TeX points; mathematical scripts and note marks scale
  normally. No bitmap Type 3 fonts were found.
- Text is extractable. There are 28 PDF outline entries; Roman/Arabic page
  labels and working internal link targets are present. Link destinations
  were structurally checked, not every external website opened from the PDF.
- Demonstrated: equation A.1, theorem/proof A.1, prose algorithm A.1,
  figure A.1, table A.1, footnote, two real citations and appendix references.
  The short proof was kept together after the first layout review.
- Every starter page was rendered. Contact sheets and individual front
  matter, body, mathematical/float and bibliography pages were inspected.
  A clean-directory build has identical text and rasterized pages to the
  inspected final PDF; its PDF is the delivered preview.
- The requirements report was generated from its Markdown using Pandoc's
  parsed document and ReportLab. Its 12 pages were rendered and inspected,
  including the comparative tables, timeline and source register. Its layout
  is a report layout, not the dissertation layout.

## Limits and future checks

No Overleaf account linking, remote GitHub creation, synchronization cycle,
or actual user-machine IDE permissions were tested. Landscape pages and
special facing-caption full-page figures are unused and untested. No PDF/A,
PDF/UA or tagged-accessibility compliance is asserted. Real names/titles,
long committee lists, imported article macros, complex tables/figures and
substantive chapter content will need renewed checks after introduction.
Metadata and approval remain unresolved; the substantive abstract, chapters,
acknowledgments and contributions have not been written.

Machine-readable results and retained final logs are in `docs/validation/`.
Preview SHA-256: `27497309dd35d101331403125a97ae3bab144ab2706f2f7df4c636d5bb0b779e`.

## Muscat four-project scaffold revalidation

Performed 2026-09-15 after the author supplied the identity mapping and
four-project architecture:

- `bash scripts/build.sh` completed successfully under pdfTeX
  3.14159265-2.6-1.40.19 (TeX Live 2018).
- Output is 22 US Letter pages, 98,529 bytes, SHA-256
  `d8cac07847f10e1cd9ac0800a8f155e7127a3de4d9ec3cec25c572723b62062a`.
- The final log has no undefined citations/references, duplicate-label report,
  overfull/underfull boxes, or font warnings. The known legacy-class caption
  warning remains.
- All seven PDF fonts are embedded Type 1 fonts; text extraction finds the
  official long name and all six chapter titles.
- The title page, both table-of-contents pages, and both MTI-placeholder pages
  were rendered and visually inspected. The official long name fits the title
  page, the four research chapters and synthesis appear in the intended order,
  and no clipping or collision was observed.

This revalidation covers metadata and empty chapter scaffolding only. It does
not validate substantive chapter prose, imported source assets, or the final
university record spelling.

## Muscat manuscript-first conversion revalidation

Performed 2026-09-15 after local conversion of all four research chapters:

- The documented build script completed successfully under pdfTeX
  3.14159265-2.6-1.40.19 (TeX Live 2018). After the final chapter-local
  navigation wording was cleaned up, two additional pdfLaTeX passes stabilized
  pagination and cross-references.
- Final output is 367 US Letter pages, 19,926,717 bytes, SHA-256
  821793008fcb183c59ad9cc42e837c4aac75934ffdd0066b1f3e513dd8878a8e.
  Research Chapters 2--5 begin on PDF pages 39, 106, 154, and 256.
- The final log has zero undefined citations, undefined references, duplicate
  labels, changed-label notices, oversized floats, overfull boxes, pdfTeX
  warnings, or missing-file errors. Forty-one underfull-box diagnostics remain
  from conservative line breaking in imported prose, tables, and bibliography;
  they do not indicate clipping. The known legacy-class caption warning and two
  automatic !h to !ht float-placement adjustments remain.
- All 35 PDF fonts are embedded; no Type 3 fonts occur. PDF metadata contains
  the unresolved working title and the official long author name
  Jose Antonio Aguirre Perez de Leon.
- The manuscript-import validator passed against the retained audit root. It
  checked four chapter manifests, nine source documents, 96 top-level section
  dispositions, 102 destination records and immutable Git blobs, 54 imported
  TeX files, 434 unique labels, and 124 cited keys. Dependency, file-type,
  local-only rights, absolute-path, and secret scans also passed.
- Chapter openings and representative prose, equation, theorem/proof,
  algorithm, table, figure, integrated-support, and extension-transition pages
  were rasterized and visually sampled across all four chapters. The sampled
  pages showed no clipping or collisions. Dense tables and selected long
  QDESN derivations use provisional compact typesetting and still require a
  final human readability review.
- A case-insensitive scan of Chapters 2--5 finds no stale appendix or
  supplement navigation. Source supporting material now appears as ordinary
  chapter sections.

This validation proves a self-contained technical conversion and local build,
not scientific acceptance, full computational reproduction, contribution-role
allocation, direct-reuse permission, committee approval, accessibility
compliance, or filing readiness. The research repositories remain external and
no source computation was rerun.

## 2026-09-16 editorial-provenance validation

Before scientific editing, the import workflow was separated into an immutable
baseline and editable dissertation derivatives. The following checks passed
under Python 3.11:

- lifecycle-invariant unit tests;
- `scripts/validate_research_audit.py` for eight sources and 32 evidence
  records;
- check-only importer verification of the five manuscript source snapshots;
- `scripts/validate_manuscript_imports.py --audit-root ...`, including all 102
  immutable source blobs, the four schema-2 import manifests, baseline/current
  revision-ledger linkage, 434 unique labels, and 124 cited keys; and
- `git diff --check` through the fast validation tier.

This validation establishes workflow safety and provenance continuity. It does
not yet certify revised chapter prose or an Overleaf build.

## 2026-09-16 scholarly-inventory validation

The read-only post-import audit completed before chapter editing. The fast
validation tier passed with the retained fixed-commit audit root and reported:

- 29 prioritized scientific, editorial, attribution, and presentation issues;
- explicit dispositions for all 95 labeled displays (46 KEEP, 30 MERGE,
  18 TEXT-SUMMARY, and 1 OMIT);
- 11 bibliography reconciliation groups, including three records that need
  factual metadata correction rather than key-only deduplication; and
- continued passage of the research-audit and manuscript-import validators,
  including all 102 immutable source blobs, 434 unique labels, and 124 cited
  bibliography keys.

The audit is a revision specification, not a certification of the imported
science. Candidate-specific coauthor roles, material-specific reuse approval,
the stronger TCSP result, administrative metadata, and an independently
inspected Overleaf build remain unresolved. The chapter pass must retain
collective attribution and narrow unsupported claims rather than fill those
gaps by inference.

## 2026-09-16 global-integration validation

After canonicalizing the 11 bibliography groups, the chapter validation tier
passed against the retained audit root. It rechecked all 102 immutable source
blobs and resolved all 118 cited keys. The final pdfLaTeX pass produced a
367-page US Letter PDF of 19,926,260 bytes with no undefined citation or
reference, duplicate-label, missing-file, or overfull-box diagnostic. The log
contains 42 underfull-box notices, the known legacy-class caption warning, and
two automatic `!h`-to-`!ht` float adjustments. The PDF is untagged and retains
the unresolved working title.

The generated bibliography was inspected for the three factual corrections:
Emily Tallman, the Nishimura--Suchard 2023 record, and Yunwen Yang, Huixia Judy
Wang, and Xuming He appear under their canonical entries. PDF SHA-256:
`3f096e7b8555f27c0ee7c83eb9fbce46b5d533ad7107b3f3b73f45dd1567f39a`.

## 2026-09-16 Chapter 2 milestone validation

The Chapter 2 milestone passed the chapter validation tier against the retained
audit root. The final build is 362 US Letter pages and 19,507,649 bytes, with
no undefined citation or reference, duplicate-label, missing-file, or overfull-
box diagnostic. Thirty-nine underfull-box notices, the known caption-package
warning, and two automatic `!h`-to-`!ht` adjustments remain. PDF SHA-256:
`82032cff68289df80e2376a43a2739cd33f904dc6a8d769f0ffc957b24ef4054`.

The Chapter 2 opening, the relocated package-design section, a dense LDVB
equation page, the Sunspots transition, the sparse-recovery table, and the
chapter ending were rasterized and inspected. Text, mathematics, and tables
were legible with no clipping or collisions. The chapter contains 14 retained
labeled displays after implementing its three MERGE and two TEXT-SUMMARY
decisions. This validates document integration and rendering, not a new run of
the external research computation.

## 2026-09-16 Chapter 3 milestone validation

The Chapter 3 milestone passed the chapter validation tier. The final build is
355 US Letter pages and 19,000,993 bytes, with no undefined citation or
reference, duplicate-label, missing-file, or overfull-box diagnostic. Thirty-
seven underfull-box notices, the known caption-package warning, and two
automatic `!h`-to-`!ht` adjustments remain. PDF SHA-256:
`04d9797e9d02b8cc501466c20a5e14f4933514bd2b38c7bb34a221e959fa2fc1`.

The Chapter 3 opening, modeling transition, dense variational algorithm page,
validation-design transition, component-removal section, interpretation text,
principal predictive-synthesis figure, paired cutoff panels, and chapter ending
were rasterized and inspected. Text, mathematics, tables, and figures were
legible with no clipping or collisions. The chapter contains 17 retained
labeled displays after implementing its six MERGE and three TEXT-SUMMARY
decisions. This validates integration and rendering; it does not constitute a
new forecast experiment, selected-model refit, or operational hindcast.

## 2026-09-16 Chapter 4 milestone validation

The Chapter 4 milestone passed the chapter validation tier against the retained
fixed-commit audit root. The final build is 343 US Letter pages and 18,913,562
bytes, with no undefined citation or reference, duplicate-label, missing-file,
or overfull-box diagnostic. Thirty-eight underfull-box notices, the known
caption-package warning, and two automatic `!h`-to-`!ht` adjustments remain.
PDF SHA-256: `910430f607f1f52f1c733c6e56ca3cf3df5d00ff61ac9c7466174a74dc848e32`.

The Chapter 4 opening; Q--DESN formulation; Gaussian baseline transition;
dense posterior, MCMC, VB--LD, and joint-quantile pages; simulation transition;
paired two-page forecast and fit-recovery figures; GloFAS table and paired
sensitivity figures; PriceFM regional figure; and chapter ending were
rasterized and inspected. Text, equations, tables, and figures were legible,
with no clipping or collisions. This validates dissertation integration and
rendering; it does not constitute a new simulation run, model fit, forecast
experiment, or computational reproduction.

## 2026-09-16 Chapter 5 milestone validation

The Chapter 5 milestone passed the chapter validation tier against the retained
fixed-commit audit root. The final build is 319 US Letter pages and 17,984,061
bytes, with no undefined citation or reference, duplicate-label, missing-file,
pdfTeX-destination, or overfull-box diagnostic. Thirty-eight underfull-box
notices, the known caption-package warning, and two automatic `!h`-to-`!ht`
adjustments remain. PDF SHA-256:
`78794d00fbd28bf43f791ed6d434ee8e13f225962f57ec22bb2951420571bc38`.

The Chapter 5 opening; quantile-window theorem and proof; MTI proposition and
global profiling proof; fractional empirical-balance section; fixed-target
generalized-Bayes computation; TCSP definition and proof-limit discussion;
validation protocol and principal table; pharmaceutical application table;
extension opening and corrected midpoint-loss sign; diagnostics; and final
discussion were rasterized and inspected. Text, equations, tables, and figures
were legible, with no clipping or collisions. This validates dissertation
integration and rendering. It does not supply the open action-matched TCSP
proof, rerun any simulation or application analysis, or establish an
implementation or empirical performance result for the proposed MTI
extensions.

## 2026-09-16 cross-chapter prose and typography validation

The Chapter 2--5 global pass removed preamble-wide small-type rules for tables
and algorithms and replaced Chapter 4's blanket equation compression with
case-specific layout. The API reference, four long Chapter 3 algorithms,
reservoir-design table, and tolerance-validation table retain locally justified
compact type. Wide equations were instead split across lines; only the DESN
state recursion retains a local `small` setting.

The chapter validation tier passed under Python 3.11 against the retained
fixed-commit audit root. It rechecked 102 immutable source blobs, 398 unique
labels, and all 118 cited keys. The final pdfLaTeX pass produced 323 US Letter
pages and 18,014,949 bytes, with no undefined citations or references,
duplicate labels, missing files, oversized floats, pdfTeX destination warnings,
or overfull boxes. Thirty-nine underfull-box notices, the known legacy-class
caption warning, and one automatic `!h`-to-`!ht` adjustment remain. PDF
SHA-256: `ac53dddd1bf1765a08be027cfa813c5dcccc627958556c0bb3ef237a4c68c5f9`.

Rendered pages for the Chapter 2 API table, Chapter 3 MCMC algorithm, Chapter 4
reservoir table and DESN recursion, finite-grid scoring equations, error-model
discussion, weighted augmented likelihood, and Chapter 5 tolerance-validation
table were inspected. Text, equations, and tables were legible with no visible
clipping or collisions. This validates document layout and integration; no
research computation or Overleaf build was performed.

## 2026-09-16 dissertation-framing validation

The Chapter 1, Chapter 6, and global-abstract pass completed the substantive
dissertation framing. The abstract contains approximately 319 words, within the
350-word indexing recommendation documented in `REQUIREMENTS-REPORT.md`. The
introduction defines the common target/update/evidence framework and the
synthesis compares all four projects without strengthening their mathematical
or empirical claims.

Fast and chapter validation passed under Python 3.11 against the retained
fixed-commit audit root. The final chapter-tier build produced a 345-page US
Letter PDF of 18,147,184 bytes with SHA-256
`a568e8fc4cc954adb08e16921e3eb9979b2bf8431542ce9c95c0af8caf37fffe`.
The log contains no undefined citation or reference, duplicate label, missing
file, oversized float, pdfTeX destination warning, or overfull box. Forty-one
underfull-box notices, the known legacy-class caption warning, and one automatic
`!h`-to-`!ht` adjustment remain.

The first build exposed one inherited Type 3 DejaVuSans font inside the PriceFM
regional-comparison source PDF. The source asset was preserved byte-for-byte;
a Ghostscript `pdfwrite` derivative converts only its plot lettering to vector
outlines. The source and derivative hashes and transformation are recorded in
`display-ledger.json`. An all-page `pdffonts` audit of the rebuilt dissertation
finds no Type 3 or Type 0 font, and all remaining reported fonts are embedded.
Rendered comparison confirmed that the plotted points, labels, legend, and
caption remain legible and visually unchanged.

The two abstract pages; Chapter 1 opening, interval-object table, contribution
boundary, and transition to Chapter 2; Chapter 6 opening, synthesis table,
principal findings, future-work section, concluding page, and transition to the
bibliography; and the font-safe PriceFM page were rasterized and inspected.
No clipping, collision, margin violation, or illegible display was observed.
The working title and approval metadata remain unresolved, the acknowledgments
remain an author task, and `\StarterDrafttrue` therefore remains active. This
validation does not establish coauthor or publisher reuse permission,
candidate-specific role allocation, committee approval, research-computation
reproduction, an Overleaf build, or filing readiness.

## 2026-09-16 final release validation

The release tier was run from an empty timestamped output directory with:

```text
bash scripts/validate.sh --tier release --audit-root /tmp/dissertation-audit-20260915.xusw2e
```

It rechecked all eight fixed source snapshots and 102 immutable source blobs,
the 29 editorial issues, 97 display decisions, 11 bibliography reconciliation
groups, four import manifests, 398 unique labels, and all 118 cited keys. The
exact accepted artifact is `build/release-20260916T081243Z/main.pdf`: 344 US
Letter pages, 18,146,885 bytes, SHA-256
`30b4e0bb3c3230544e941f7eae82dcabb44f08e9283ae9809aaade45196c9900`.
The release directory is ignored build output and the PDF is not committed.
Ordinary pdfTeX creation metadata means a later correct rebuild need not have
the same byte hash.

The final log has zero undefined citations, undefined references, multiply
defined labels, missing files, overfull boxes, fatal errors, or emergency
stops. It retains 41 underfull-box notices, the documented legacy-class caption
warning, and one automatic `!h`-to-`!ht` float adjustment. Those notices were
reviewed and do not identify clipped or missing content.

Independent PDF checks found 344 of 344 pages at 612 by 792 points, 33 font
records all embedded, no Type 3 or Type 0 font, no encryption, and no
JavaScript. A word-coordinate audit found zero body-text envelope violations
using 107.4--522.6 pt horizontally and 89--702.6 pt vertically. It found one
physically centered footer on every page except the unnumbered first two
leaves: centers range from 305.999 to 306.001 pt on a 612 pt page, and the
minimum footer-to-bottom clearance is 65.819 pt.

Physical chapter openings are pages 27, 39, 103, 148, 245, and 323; the
bibliography begins on page 334 and ends on page 344. The title/front-matter
sequence, first and last contents/list pages, both abstract pages,
acknowledgments, every chapter opening and ending, the bibliography opening,
and its final two pages were rasterized. Twenty-three pre-bibliography control
rasters were pixel-identical to the already inspected framing build. The final
bibliography opening and ending were then inspected directly. Text, equations,
tables, figures, headings, and page numbers are legible with no visible
clipping, collision, or stranded final reference line.

The inspection exposed a DOI stranded alone on a 345th page when bibliography
entries were separated by 12 pt. Reducing only `\bibsep` to 11.5 pt preserves
single-spaced entries and a visible near-baseline inter-entry separation while
placing the complete final entry on page 344. No bibliography content or
citation changed; the clean release build and all independent checks were
rerun after this adjustment.

This is a technically validated working dissertation, not a filing-ready
artifact. The title, committee/dean/date fields, acknowledgments, granular
contribution statements, publication/reuse clearances, and applicable AI-use
disclosure remain unresolved, so `\StarterDrafttrue` remains active. No
research computation was rerun, no research repository was modified, and no
Overleaf build or artifact was inspected during this release audit.

## 2026-10-08 reader-first restructuring release

The approved reader-first conversion was validated from a fresh timestamped
output directory with:

```text
bash scripts/validate.sh --tier release --audit-root /PATH/TO/IMMUTABLE/AUDIT-CLONES
```

The public record deliberately omits the machine-local audit path. Fresh
detached clones were checked out at the eight commits already fixed in
`source-manifest.json`; none of the original research working trees was fetched,
switched, reset, cleaned, built, or edited. The release gate passed 10 unit
tests and rechecked eight source records, 32 claim-evidence records, 29
editorial issues, 97 display decisions, 11 bibliography groups, four chapter
manifests, nine source documents, 96 section dispositions, and all 102
immutable imported Git blobs. It also resolved 48 active TeX files, including
one macro-expanded compiler input; found 421 unique active labels; verified all
14 body-to-appendix records and bridges; and covered all 33 active visuals in
the accessibility ledger.

The accepted local release candidate is ignored build output at
`build/release-20261008T063557Z/main.pdf`: 361 US Letter pages, 18,176,334
bytes, SHA-256
`80cee7e8e46f831029d6a810434b47fef742d1be95677e70830e6eca601d476c`.
Its final log has zero undefined citations or references, multiply defined
labels, unstable-label notices, missing files, overfull boxes, fatal errors, or
emergency stops. Forty underfull-box notices remain and were treated as
line-breaking diagnostics rather than failures. All 33 reported font rows are
embedded; no Type 3 or Type 0 font is present. The PDF is searchable, uses PDF
1.5, and is untagged.

The reading body ends on numbered page 203. Appendix A begins on 204,
Appendices B--E begin on 208, 222, 231, and 296, and the bibliography begins on
323 and ends on 333. Their corresponding physical PDF pages are 232, 236, 250,
259, 324, and 351--361. Chapter openings, the Chapter 6/Appendix A boundary,
all five appendix openings, and both bibliography endpoints were rasterized.
Direct visual inspection and word-coordinate checks found no clipping,
collision, stranded heading, or margin anomaly; inspected text bounds remained
inside the established manuscript envelope. The opening statements of
Chapters 3--5 were corrected during this review so that they accurately
describe which technical material is retained in Appendices C--E.

The fallback build now uses four pdfLaTeX passes around BibTeX on muscat's
legacy TeX Live 2018 installation, because the class writes list and
cross-reference state late. Release validation rejects a remaining
`Label(s) may have changed` warning. It also records TeX's `.fls` dependency
graph and regression-tests missing literal inputs, active duplicate labels,
inactive demonstration content, macro-expanded inputs, moved displays, and
absolute machine paths.

This release validates the structural reorganization and preservation of the
fixed-source evidence. It does not rerun research computation, establish
material-specific reuse permission, resolve candidate/coauthor role detail,
verify an Overleaf build, or establish filing readiness. Muscat's PDF is not
tagged and therefore is not claimed to satisfy WCAG 2.1 AA or PDF/UA. A modern
tagging-capable build, external accessibility checking, and manual review of
reading order, mathematics, tables, contrast, metadata, and alternative text
remain filing gates.

## 2026-10-28 final reader and statistical revision release

The advisor-directed reader and statistical revision was validated from a new
timestamped output directory with the release tier and the five immutable audit
clones used by the current import manifests. The machine-local audit path is
intentionally omitted from this public record. The gate passed 10 unit tests;
rechecked eight source records, 30 claim-evidence records, 29 prioritized
editorial issues, 102 display decisions, four import manifests, nine source
documents, 96 section dispositions, and all 102 imported Git blobs; verified
120 cited keys; and resolved 83 active TeX files, 482 active labels, six
migration records, and 47 active visual records.

The accepted ignored artifact is
`build/release-20261028T044714Z/main.pdf`: 414 US-Letter pages, 20,457,322
bytes, PDF 1.7, SHA-256
`49b0bc25f5c4b46c474379d3b7f33bfbfd01a3a28cb77660db63a4a8c5f0e409`.
The final log has zero undefined citations or references, unstable or multiply
defined labels, missing files, overfull boxes, pdfTeX warnings, fatal errors,
or emergency stops. It retains 26 underfull-box notices, two automatic
`!h`-to-`!ht` adjustments, and the documented legacy-class caption warning;
none indicates lost or clipped content. All 52 reported font rows are embedded
and no Type 3 font is present. The PDF remains untagged.

PDF-text inspection found none of the malformed appendix strings or internal
production terms targeted by this revision. The title page, contents, figure
and table lists, abstract, acknowledgments, all six chapter openings, all five
appendix openings, the corrected statistical passages, the Chapter 5
body-to-extension transition, and both bibliography endpoints were rasterized
and reviewed. The chapter openings are physical pages 25, 37, 84, 123, 151,
and 187; Appendices A--E open on physical pages 199, 203, 217, 226, and 337;
the bibliography occupies physical pages 403--414. The inspected headings,
text, equations, page numbers, and transitions are legible without visible
clipping, collision, or stranded content. Appendix displays remain numbered
and locally referenceable but are excluded from the global lists, reducing the
front matter from the prior 38 Roman-numbered pages to 24; the abstract now
begins on page xxii.

This release validates the thesis source and local muscat artifact, not filing
readiness. The title, committee/dean/date fields and acknowledgments remain
explicitly unresolved; material-specific reuse permission and granular
candidate/coauthor roles remain open; and no research computation or source
repository was changed. The untagged PDF still requires a modern accessible
build and external/manual accessibility review. A GitHub push does not itself
verify an Overleaf pull, compile, or rendered artifact, so that remains a
separate handoff.
