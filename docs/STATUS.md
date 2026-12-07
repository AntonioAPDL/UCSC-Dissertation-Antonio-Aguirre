# Project status

## 2026-12-07 RNNC acknowledgment clarification

Added the author's approved sentence to the acknowledgment on page
xiii, identifying AI assistance with numerical equivalence testing of
our R implementation against the original MATLAB implementation
provided as supplementary material by Klein et al. (2023). The
existing disclosure and responsibility statement remain unchanged.
The sentence is blue for review. No chapter, numerical result, table,
figure or bibliography entry has changed. Both proofs retain 208
pages; all 74 fast tests and validation gates pass.

## 2026-12-07 completed K73 forecast uncertainty replay

The author-requested read-only monitoring ended when the K73 replay
published its completed output. The replay reused the frozen AL/VB fit,
126 posterior slope draws, 16 recursive paths per draw and original
seeds. All 378 archived direct posterior score rows reproduced, and
canonical forecasts matched within 5.11e-15. Independent pointwise
interval and ratio verification completed successfully.

Table D.5 now has all 36 numerical cells. The final K73 relative
forecast interval width is 0.995 (median over seven common
probabilities, relative to K7), confirming that overall forecast
interval widths remain similar across grids. At K73 the per-level
ratios decrease from 1.134 at probability 0.05 to 0.818 at 0.95:
lower-quantile intervals widen and upper-quantile intervals narrow
relative to K7. This contrasts with the fitted interval ratio 0.702.
The main-text summary and compact covariance discussion now reflect
the completed evaluation without claiming systematic undercoverage.

The latest proof is still 208 pages, with the update on printed
page 86 and pages 164--165 (Table D.5). Both prior RNNC corrections
and all other numerical results, references, tables and figures
remain intact. The four-grid supplementary analysis is complete
within the agreed scope; no missing numerical cell or further run
is required. See the latest validation record.

## 2026-12-07 completed four-grid MQ--DESN sensitivity

The author's requested K_fit=73 extension is incorporated in Section 4.5
and Appendix D.3.2, in addition to K_fit=7,19,37. The four fits are
evaluated at the same seven probabilities; the archived design, targets,
prior hyperparameters and propagation contract were verified.
Table D.5 now gives all four grids. From 7 to 73 levels, fitted and
forecast quantile RMSE increase by 34% and 46%, while both forecast
aCRPS scores change by less than 0.4%. The mean extreme-quantile spans
narrow modestly and change little beyond 37 levels. The median slope
SD ratio reaches 7.970 and the fitted posterior quantile interval-width
ratio falls to 0.702. The fixed-feature covariance diagnostic
supports the observed contrast. The two lowest probabilities have
smaller median slope SDs at 73 than at 37, so the text does not
claim monotonic growth at each probability.

The K_fit=73 pointwise forecast interval width is not evaluated in
the table; the available archived forecasts contain the canonical
quantiles and aggregate score draws, not the pointwise posterior
quantile draws needed for that summary. No lengthy forecast replay
or model refit was required. The fitted width was reconstructed
from the saved VB packet and archived seed, reproducing all 126
draw-specific RMSE values. The earlier three forecast-width ratios
remain unchanged. The findings motivate further posterior calibration
research rather than establish undercoverage.

The updated blue and black proofs retain 208 pages. Review the
Chapter 4 summary on printed page 86 and Appendix D.3.2 on pages
164--165 (Table D.5 on page 164). Both recent RNNC advisor corrections,
all river revisions, numerical figures, other tables and bibliography
are unchanged. All 74 tests and full fast validation pass.
This closes the approved supplementary K sensitivity extension for
the current advisor review.

## 2026-12-07 final RNNC advisor follow-up

The two new advisor notes in `ae1c73a` (Update last revisions.) have
been resolved on `post-defense/rnnc-advisor-final-20261207`. Section
4.1 now compares RNNC's scalar-series distributional model and
cross-region forecasting construction with direct conditional quantile
regression. It clarifies the common transformed-distribution structure,
ridge versus quantile-specific horseshoe regularization, separate
marginal estimation and uncertainty, MCMC across RNNC reservoirs,
and our MCMC/VB procedures conditional on a selected DESN realization
with separate reservoir sensitivity analyses. The author-approved
software clarification in Section 4.5 and Appendix D.3.1 identifies
our R implementation, the published formulation and preprint appendix,
and the numerical equivalence tests with MATLAB reported by the author.

The five earlier river comments and all numerical results, study
specifications, figures, tables and bibliography entries remain
unchanged. Both new corrections are blue; the two red notes are absent.
The validated proof remains 208 pages. Review the methodological
comparison on printed pages 65--66, software pointer on page 86,
and implementation description on page 162, followed by Table D.4
and Figure D.1 on page 163. The K sensitivity results on pages
164--165 are unchanged. All 74 tests and the full fast validation
gate passed. No additional research analysis is required within the
agreed scope. The combined review candidate is ready for the final
GitHub/Overleaf handoff and advisor review; neither Overleaf
synchronization nor final filing approval is asserted here.

## 2026-12-05 approved post-defense review handoff

The author approved proceeding with the combined river and DESN
revisions without waiting for the K_fit=73 extension. The completed
K_fit=7,19,37 AL/VB sensitivity comparison is the agreed scope for this
review, and the additional fitted grid is deferred rather than a
release requirement. No manuscript text, evidence, numerical values,
or assets change relative to the validated review candidate `850127f`.
The approved copy retains blue revision markup and the 208-page proof.
The earlier decisions to omit the additional river analyses and new
theoretical work remain in effect.

The combined candidate is approved for fast-forward integration on
GitHub main. The next step is the author's explicit Overleaf pull and
compilation, followed by advisor review of Chapters 2 and 4. Overleaf
synchronization and final filing approval are not yet confirmed.

## 2026-12-05 advisor comments reconciled with DESN revisions

All five Chapter 2 comments from the advisor-reviewed main
(`8ed3939`) have been addressed on `post-defense/qdesn-selection-20261204`,
which includes that commit through merge `e06099e` and preserves the
DESN checkpoint `2f7351e`. The revised opening explains the relevance
of lower and upper discharge quantiles to drought and flood conditions
and connects the motivation to the product discrepancies. The covariate
reminder gives the three information sources without specifying the
component count, as requested; the full specification remains in
Section 2.4.1. The proposed future MCMC comparison is removed from
Chapter 2, the CRPSS interpretation now follows its displayed definition,
and Figure 2.3 identifies the 0.025 and 0.975 synthesized predictive
quantiles. The conclusion was compacted to avoid an isolated last line.

The five red editorial notes have been resolved and the agreed new text
is blue. No new bibliography entries, figure assets, model fits, or
numerical results were introduced. Both blue and black proofs have 208
pages, with identical extracted text. The affected Chapter 2 passages
are on printed pages 11--12, 17--19, 23--24, 26 and 33. The DESN
comparison remains intact (Table D.4 on page 163, Table D.5 on page 164).
All 74 fast-gate tests pass. The K_fit=73 extension remains the only
pending scientific item in the approved DESN revision scope.

The combined feature branch is ready for author review. Main and
Overleaf synchronization are reserved for the author's approval;
the advisor comments and the DESN revisions coexist in one reviewed
candidate. See the latest entry in `docs/VALIDATION.md`.

## 2026-12-05 reader refinement of the quantile-grid comparison

The author's review of the CQR and grid-sensitivity discussion is
implemented and locally validated. Section 4.2.4 explains why common
slopes imply predictor-independent conditional quantile separation,
whereas adjacent-slope shrinkage allows predictor-dependent separation.
The fitted-versus-evaluated distinction is localized to Section 4.5.4
and Appendix D.3.2, which use K_fit for the varied fitted grid and
K_eval=7 for common evaluation. At the author's request, the general
forecast-score clarification was removed from Section 4.4.2. Revised Table D.5
includes the two verified mean 0.95-minus-0.05 quantile spans and is
centered at 86% of text width with the established font and rules.

From K_fit=7 to 37, average fitted and forecast quantile separation
decreases by 1.3% and 3.4%, respectively, with the forecast difference
mainly above the median. This modest change is distinct from the
approximately 25% relative reduction in fitted posterior quantile
interval width. The discussion leads with these findings and the
increase in RMSE despite similar forecast scores; it then explains
the covariance effect and relates CQR's common slopes to the growing
MQ--DESN parameter dimension. The concluding paragraph explicitly
connects the correlated quantile estimating functions, repeated-response
loss contributions, and averaged loss ell_G/K_fit as a topic for
posterior calibration research. Conclusions are confined to the
particular AL/VB experiment.

The current 209-page review proof locates these changes on printed
pages 72, 75, 87 and 165--166 (Table D.5 on page 165). A float boundary
keeps the primary multiquantile figure from interrupting the new
paragraph. The RNNC subsection is unchanged and now occupies
pages 163--164. All 74 fast tests passed; both review and black proofs
were checked. No numerical results were changed or new fits run.
The K_fit=73 extension remains the sole outstanding scientific
update. Review markup remains active. The DESN revisions are
checkpointed separately from the advisor-reviewed main; integration
and Overleaf synchronization await the author's review.

## 2026-12-05 post-defense quantile-grid sensitivity and CQR

The preliminary part of Chapter 4 revision item 5 is implemented and
locally validated on `post-defense/qdesn-selection-20261204`.
Section 4.2.4 relates the common-slope restriction of MQ--DESN to the
composite quantile regression criterion of Zou and Yuan (2008), retaining
quantile-specific intercepts. Section 4.5.4 introduces the completed
K=7,19,37 AL/VB sensitivity comparison on the supplementary regime-shift
series. Appendix D.3.2 presents the matched-grid design, the seven-row
Table D.5, the within-level covariance explanation, and the implications
of refining the summed loss and indexed difference prior. The observed
narrowing of the fitted intervals alongside greater marginal slope
standard deviations and RMSE motivates uncertainty-calibration research;
it is not presented as established undercoverage. No prior, fit, result,
or research implementation was changed.

The new appendix subsection occupies printed pages 164--165. The
previous RNNC comparison remains on pages 162--163. A focused typography
repair uses bold Greek symbols for Sigma and Omega in the existing
Appendix D equations, correcting missing glyphs without changing the
equations. The 208-page blue and black proofs have identical extracted
text; all 74 fast-gate tests pass. See `docs/VALIDATION.md`.

The only outstanding scientific update in the approved DESN revision
list is the K=73 extension. Add the fourth table column and update the
interpretation only after its completed source outputs are verified.
The current comparison is ready for review, with blue markup active
and no synchronization performed.

## 2026-12-05 post-defense RNNC supplementary experiment

Item 6 of the Chapter 4 committee revision is implemented and locally
validated on `post-defense/qdesn-selection-20261204`. Section 4.5.4
summarizes the illustrative RNNC comparison, and Appendix D.3.1 contains
the design, RNNC specification selection, posterior summaries, Table D.4
and Figure D.1. The two appendix pages explain the distinct inferential
targets using a five-model forecast aCRPS table and fitted/forecast
quantile RMSE panels for MQ--DESN under AL and RNNC. The discussion
identifies a deeper copula representation and comparisons across
generating mechanisms and replicate series as future work.

All four quantile regressions attain slightly smaller DGP-integrated
and realized finite-grid aCRPS than RNNC for the one supplementary
trajectory; the differences in quantile RMSE are more pronounced.
The original eight-mechanism study and its figures, tables and numerical
results are unchanged. No new model fitting or forecasting was needed.
The independent R implementation and its versioned preprint source
are attributed accurately. Full numerical and calibration receipts remain
in the ignored local evidence records; the thesis build is self-contained.

The 205-page blue and black proofs pass the fast validation suite
(74 tests) and have identical extracted text. The new subsection occupies
two pages (162--163), with the table and figure together on page 163.
See `docs/VALIDATION.md` for the proof locations and checks.
Item 5 (K=73 sensitivity comparison) remains deferred. The earlier
Chapter 4 revisions are preserved. The review color switch remains on;
these changes await the author's review before the synchronization handoff.

## 2026-12-04 post-defense DESN selection revision

The first Chapter 4 revision is implemented locally on
`post-defense/qdesn-selection-20261204`. Section 4.4.3 describes the
reservoir settings held fixed, the two Gaussian comparisons, and the
three-level AL comparison by mean forecast check loss. Figure 4.1 follows
the selected reservoir through the full separate and joint quantile fits
and MCMC where used. The chapter also explains the single-quantile case
and reports the preliminary and sensitivity comparisons. Appendix D
gives the exact ridge posterior and numerical starting values. The first
item passed final review. Item 2 adds four reservoir tables cited from
Section 4.4.3. They cover the single-quantile AL check-loss comparison,
the multiquantile simulation, and streamflow correction. At the author's
request following committee discussion, the single-quantile table is
restricted to nine AL specifications. A specifications table
for electricity prices is included using the author's verified 38-zone
Q--DESN specifications. Item 3 now summarizes the reference prior-scale
grid, alternative joint shrinkage scales, and repeated reservoir draws
in Section 4.4.3. Item 4 adds the RNNC discussion and reference in Section
4.1. Item 5 is ready for review of the proposed quantile-grid comparison.

## 2026-12-04 river chapter presentation pass

Chapter 2 and Appendix B incorporate the author's prose cuts and the final
review corrections. Appendix B.3.2 states the historical and forecast
discrepancy moments under the variational approximation. The four river
table notes use the same configuration definitions as the chapter, and
Figure B.1 has clearer panel headings. The current local proof and its
validation are recorded in `docs/VALIDATION.md`. Review markup is active.

## 2026-12-04 post-defense river discrepancy interpretation

The third currently authorized river-analysis point is implemented and locally
validated on `post-defense/river-objective-20261203`. Chapter 2 now defines
the aggregate source discrepancy
`F_t' delta_t^j = mu^j_{p0,t} - mu^o_{p0,t}`, explains its retrospective and
forecast roles, and keeps it distinct from a realized product--gauge error,
fixed bias, or causal effect. The fitted dry/wet trajectory paragraph and its
claim record now correctly state that gauge quantile locations combine the
shared trend--seasonal state and transfer contribution; source discrepancies
enter the product equations instead. Appendix B now gives the corresponding
posterior mean and variance from the smoothed state moments and states the
source, time, and probability-level comparisons supported by that projection.

No discrepancy plot was added. The fixed Corrected-3 archive does not retain
complete selected-fit trajectories and uncertainty summaries, and the older
historical graphics do not have current provenance. The proposed
origin-specific quantile/Gaussian comparison and time-varying-shape note remain
deferred at the author's direction. No model, numerical result, figure, table,
research source, or concurrent run changed.

All 74 fast-gate tests pass. The final 198-page blue and black proofs have
byte-identical extracted text, ten underfull and zero overfull notices, and no
blocking TeX diagnostic. The chapter and appendix sources received a final
statistical-style review; the active river displays and affected physical
pages 29 and 154--160 were inspected. A float boundary keeps the complete
posterior projection together, and Appendix B ends without an orphan page.
Exact evidence, exclusions, hashes, and checks are recorded in
`docs/post-defense-river-discrepancy-20261204.md`. The review-color switch
remains on. No push, merge, GitHub publication, Overleaf synchronization, or
advisor circulation is included.

## 2026-12-03 river-display consistency and Table B.3 curation

Figures 2.2 and 2.3 now use the same white background, core typography,
statistical palette, and labeled flow-reference treatment. Their different
panel structures remain because Figure 2.2 compares the two gauge-based fits,
whereas Figure 2.3 presents the source-inclusive synthesis. At the author's
request, N-M-T1 has also been omitted from Table B.3 without blue review
marking, and the connected appendix sentence has been updated.

The underlying forecasts, scores, intervals, and source inputs are unchanged.
Two renders of Figure 2.2 and the tracked output are byte-identical. The
73-test fast gate passes, and the 198-page blue proof has no overfull box or
blocking TeX diagnostic. Pages 37, 39, and 151 were inspected. Exact hashes
and checks are recorded in `docs/river-display-consistency-20261203.md`. No
push, merge, GitHub publication, or Overleaf synchronization is included.

## 2026-12-03 post-defense fitted river interpretation

The fitted-model river unit is implemented and locally validated on
`post-defense/river-objective-20261203`. Chapter 2 now interprets the selected
exAL-M-T1 shape and working-likelihood scale summaries and directs the reader
to a selective Appendix B.2. The appendix adds two readable parameter tables
and one combined dry/wet fitted-quantile figure. The interpretation is limited
to the December 25, 2022 variational fit and explicitly distinguishes working
likelihood scale from predictive standard deviation and total fitted quantiles
from a latent-state decomposition.

All evidence is fixed to the clean Corrected-3 commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`. The import verifier checks every
rounded entry in both 21-row source CSVs and the byte identity of both figure
panels. No model, state decomposition, simulation, resampling, forecast, or
research repository changed. The long-cycle and historical discrepancy
graphics remain excluded.

The 72-test fast gate passes. Final blue and black builds contain 198 pages,
have byte-identical extracted layout text, and have no overfull box or blocking
TeX diagnostic. Nine affected pages were inspected. Exact hashes and checks
are recorded in `docs/post-defense-river-fitted-interpretation-20261203.md`.
The review-color switch remains on. No push, merge, GitHub publication,
Overleaf synchronization, or advisor circulation is included in this unit.

## 2026-12-03 post-defense river comparison revision

The second river-analysis unit is implemented on
`post-defense/river-objective-20261203`. Chapter 2 now groups the nine
Bayesian specifications by forecast information, presents a common-scale
comparison of the AL and exAL gauge-based quantile syntheses at the December
2022 high-flow origin, and then turns to the source-inclusive exAL-M-T1
analysis. The aggregate table is reorganized into U-T1, M-T0, and M-T1 groups
without a numerical change. Appendix B retains the all-origin table and explicitly
qualifies the selected high-flow case.

The new figure is a deterministic thesis display from five hash-locked saved
outputs in the clean Corrected-3 authority at
`c0bfccaa7cec698c016626ee30187f18a56d495c`; no model was refitted and no
research repository was modified. The figure reproduced byte-for-byte, and
the article import helper now verifies the thesis-adapted tables without
overwriting them.

The 71-test fast gate and all source/style/provenance controls pass. Blue and
black builds contain 193 pages, have identical extracted layout text, and
have no overfull box or blocking TeX diagnostic. Nine affected pages were
inspected. The implementation and exact hashes are recorded in
`docs/post-defense-river-comparison-20261203.md`. The review-color switch
remains on; no push, merge, GitHub publication, or Overleaf synchronization is
part of this local unit.

## 2026-12-03 first post-defense river objective revision

The first river-analysis correction is implemented on
`post-defense/river-objective-20261203`.  Chapter 2 now leads with predictive
quantiles of future USGS gauge discharge, explains how paired retrospective
records inform source-specific discrepancies, and states how issued ensemble
members enter the common future state through those evolved discrepancies.
The revision also identifies importance-weight degeneracy in the inherited
ISVB update as the principal obstacle addressed by the joint Laplace--Delta
scale--skewness approximation.  Quantile-specific inference and forecasting
remain the primary analysis; synthesis is now described as an additional
post-fit procedure for combining the completed fits.  No model, equation,
result, figure, table, appendix, or research source changed.

A single switchable environment renders the post-defense revisions in blue for
advisor review and in black for the eventual filing copy.  The 71-test fast
gate passes.  Blue and black builds both contain 191 pages and have identical
extracted layout text.  Physical pages 25, 31, and 32 of the blue build were
inspected without a layout defect.  The exact scope and evidence are recorded
in `docs/post-defense-river-objective-20261203.md`.

The GitHub and local baseline remain equal at `b57c1d899c5a`.  The author
indicated that the Overleaf synchronization step was complete; no new source
difference was published, and an independent Overleaf build is not claimed.
The next river unit is the committee-priority comparison taxonomy and
gauge-based forecast figure, after review of this opening correction.

## 2026-11-12 sentence removal published and PDF delivered

The sentence-removal implementation `824486d2d726c2ae06aa05457817538d23fdb345`
was integrated through `e7f1f1f649729d53c6fa6a64466077c2d2540302`, tested
on the combined tree, pushed to main, and freshly read back. Its tree
equals the release-tested source. The authoritative rebuilt PDF was then
uploaded to the author-designated Drive folder and checked by metadata,
folder membership, size, and readable-PDF readback. The removed sentence
is absent. The private file link is retained in the ignored delivery receipt.
No sharing permissions were changed. This documentation receipt changes
no manuscript bytes, scientific result, or accepted PDF.

## 2026-11-12 requested Chapter 5 sentence removed

The redundant sentence following Proposition 5.2 was removed exactly as
requested. This is the only manuscript edit relative to main `9805736`.
The 71-test source-aware release gate passed, and the rebuilt authoritative
189-page PDF is `build/release-20261112T060155Z/main.pdf`, SHA-256
`f9da6ff8d05299dca8978b3a9e6f569427cb353ce811dd8a850a5157f07ad894`.
Only physical page 108 changes in the complete layout-text comparison; it
was rendered and inspected without clipping or overflow. Current derivative
records are refreshed and previous release/publication receipts retained.
Actual main promotion and Drive upload are recorded after their readbacks.
See `docs/ch05-sentence-removal-20261112.md`.

## 2026-11-12 Chapter 5 polish merged and remotely verified

Manuscript commit `f7c3125e7733bdf91de10f30ed3fb60df03f4a6c` was merged
through `783d5ef613e5721ff54b96b24e0a240ebc2185d0`, with the recorded
baseline main and manuscript commit as its two parents. Its tree equals the
tested editorial tree. All 71 tests and the source-aware fast gate passed
on the actual merged tree. The editorial branch, integration branch, and
main were pushed through command-line Git, and a fresh remote readback
confirmed the integration commit on main. This following documentation
receipt changes no manuscript or scientific asset.

No token was needed for the existing SSH transport. Overleaf was not pulled
or independently compiled: preserve any newer advisor edits, then use the
linked dissertation project's Pull from GitHub and compile.

## 2026-11-12 Chapter 5 post-migration polish release-validated

The approved polish clarifies RQR attribution, the MPI functional name,
retained-mean tilt, and generalized-posterior computation. Three population
results are now propositions without changing their statements or proofs.
The main duplicate empirical-balance display is condensed to a cited bridge,
and the attainment table moves to Appendix E. The pharmaceutical table is
reduced to three columns with unchanged retained numerical values.

Results and synthesis now give the verified width comparisons: 39/72 (54.2%)
overall and 36/54 (66.7%) among asymmetric designs, with a largest reduction
of 30.6% for strongly skewed lognormal sampling. The stale simultaneous
cutoff-calibration sentence is corrected, while adverse calibration bounds,
iteration caps, and unfavorable comparisons remain. The assistance disclosure
is concise and consistent with the recorded work. Abstract and Chapter 1
were reviewed and retained unchanged. No scientific jobs were run.

All 71 tests, frozen-source controls, and the complete release build pass.
The accepted artifact is `build/release-20261112T053327Z/main.pdf`, 189 pages,
SHA-256 `dbe16ce5173c12886203fbd982e461e606620d6a96fbc849a9d15a48488b5fa7`.
It has ten underfull and zero overfull boxes. Eighteen affected pages were
rendered or compared with the already inspected identical renders; the proof
page-break repair was re-inspected. The exact review map and before/after
text are in `docs/ch05-postmigration-polish-20261112.md` and its JSON companion.
The prior migration and publication receipt remain byte-identical.

This is the tested pre-promotion checkpoint. Actual Git promotion and remote
readback are recorded only after they occur. An Overleaf pull and independent
compile remain distinct from GitHub publication.

## 2026-11-11 Chapter 5 migration merged and pushed

The release-validated manuscript commit
`fda33763a77317f3a9d9a9803c29f59d81236ce4` was merged through the explicit
two-parent integration commit
`fa584946e900cd0fff658c4ae549b4f98d6d4e79`. Its parents are the previous
main `3f264eaf4fa9b398753945fc3cb20f70178e383d` and the manuscript commit.
The merge tree equals the tested manuscript tree, and the merged-tree fast
gate passes all 48 tests and source controls. Both the editorial and
integration branches were pushed; a fresh fetch verified GitHub main at
the merge commit. This documentation receipt follows that verified merge
without changing manuscript or scientific assets.

The extensions sign correction is separately merged and remotely verified
at `488d072507f977362ba6c2890e02692e81df9d72`. No model runs were launched,
stopped, or retuned. The source typo does not require ECM/Gibbs reruns.
Overleaf was not published by this task: pull the updated dissertation main
from GitHub and compile there, preserving any newer advisor edits first.

## 2026-11-11 Chapter 5 ECM/Gibbs source migration release-validated

The author-directed Chapter 5 revision replaces the active convex-profile
computation and results with the authentic finite-iteration MTI--ECM packet
at RQR source `cab844d0695fe13fa3f610615d282972112eba51`. The chapter and
Appendix E now derive the generalized posterior, Gaussian/GIG conditionals,
and separate Gibbs and ECM algorithms. The three curated population results
and the selected Figure 5.1 remain. The extension midpoint-display sign is
corrected at `66a63ddc389b1492444e6c9e4611c5076ed1ad19`, merged and pushed
to that repository's main at `488d072507f977362ba6c2890e02692e81df9d72`.
The audited numerical ECM and Gibbs code already used the correct sign;
no model rerun was required or launched.

The revision updates the complete empirical packet and connected prose.
It preserves the changed width comparisons, adverse calibration bounds,
iteration-cap counts, and the distinction between fixed-target Gibbs
uncertainty and a validated tolerance-selection procedure. No unreported
Gibbs values or speedup are asserted. The two simulation graphics are
reproducible presentation derivatives of frozen summaries with readable
labels, not new scientific fits.

The full release gate passes 48 tests, 132 immutable import-source blob
checks, the additional MTI source records, historical advisor controls, and
all structure/voice/dependency checks. The accepted artifact is
`build/release-20261112T043413Z/main.pdf`: 189 US-Letter pages,
3,988,713 bytes, SHA-256
`8ddddb4a241c68341d06ffb4054ca2f4c3727eb701ea389a72d2f98448235db0`.
It has ten underfull and zero overfull boxes; all 32 fonts are embedded and
none is Type 3. Rendered inspection confirms the two algorithms stay intact
and the revised figures/tables are legible.

The implementation and source records are
`docs/ch05-mti-ecm-gibbs-migration-20261111.md` and its JSON companion.
This is the validated pre-promotion checkpoint. A later synchronization
entry records the actual main merge and remote readback. An Overleaf pull
and independent compile, reuse clearance, signatures, and accessibility
remediation remain distinct tasks.

## 2026-11-10 plural voice enforcement and Figure 5.1 options

The active manuscript contains no first-person singular authorial prose.
The remaining third-person reference to the dissertation student in the
formatting-demonstration source was replaced by first-person plural, and the
permanent voice validator now rejects both first-person singular and
third-person self-reference in active TeX. The expanded test suite covers the
accepted plural form and both prohibited forms.

Five population alternatives for Figure 5.1 were generated without changing
the active thesis figure. The six-page review PDF compares an exAL, a strongly
asymmetric AL, a reflected lognormal, a reflected Gamma, and a Beta
distribution at content 0.80. All intervals are population calculations after
standardization. The review record and generator are
`docs/figure5-1-distribution-options-20261110.md` and
`scripts/generate_mti_figure5_1_candidates.R`. The author subsequently selected
Option C. Figure 5.1 now uses that strongly left-skewed population illustration;
the title remains distribution-neutral and the caption records its construction
briefly for reproducibility. The complete 184-page build passes with ten
underfull and zero overfull boxes; rendered physical page 104 shows no clipping,
collision, or unreadable plot annotation.

## 2026-11-10 final voice, exdqlm, and MTI revision release-validated

The approved final revision is implemented at manuscript commit `c2e4855`.
Authorial statements now use first-person plural, while statistical objects are
the grammatical subject where no authorial subject is needed. Chapter 3 and
the connected abstract, introduction, acknowledgments, synthesis, source
manifest, and claim ledger distinguish the original `exdqlm` 0.1.1 package and
inherited exAL/exDQLM methods from our later package contribution. Chapter 5
and Appendix E now retain four formal results: three population-identification
results in the chapter and the convex midpoint profile used for computation in
the appendix. Secondary results were integrated as derivations or omitted when
they were not needed for the dissertation argument.

The response matrix is fully closed. A permanent validator rejects
first-person singular prose, the targeted generic phrases, reintroduction of
the removed MTI results, or loss of the original/current package snapshot
boundary. Fast, chapter, and release gates pass all 26 tests, all advisor and
author response controls, the research and editorial audits, the revision and
appendix ledgers, and 120 immutable source-blob checks.

The accepted ignored artifact is
`build/release-20261111T021858Z/main.pdf`: 184 US-Letter pages, 4,139,664
bytes, PDF 1.7, SHA-256
`82ec659b5f1378cc4646b3763c14f53cc1f03e720e4f0b1865377d8a3d11846d`.
The log has ten underfull and zero overfull boxes and no blocking diagnostic.
All 32 fonts are embedded and no Type 3 font occurs. The abstract,
acknowledgments, software-chapter opening, MTI identification theorem,
synthesis, and Appendix E profile pages were rendered and inspected without
layout defects.

The release-bearing revision was fast-forwarded to `main`, pushed, and verified
on the remote at commit `3ebb0f2`. The PDF remains untagged;
material-specific reuse review, signatures,
institutional approval, and accessibility remediation remain filing-stage
tasks. Overleaf still requires a deliberate pull from GitHub and an independent
compile.

## 2026-11-10 final author-style revision release-validated

The author-directed terminology and readability revision is complete at
manuscript commit `d076051b4ba1e4dee391aad882cb9fb4453352e9`. The abstract,
acknowledgments, six chapters, active appendices, and connected table text now
use direct statistical prose and consistent contribution, generalized-Bayes,
distributional, and quantile-crossing terminology. The MTI chapter received a
complete sentence-level pass. Scientific claims, numerical results, proofs,
citations, figures, and source authorities were preserved.

The complete release gate passed all 20 tests and rechecked the fixed research
sources. The accepted ignored artifact is
`build/release-20261110T102200Z/main.pdf`: 186 US-Letter pages, 4,146,465
bytes, PDF 1.7, SHA-256
`89855c527c712777cdc92dd0671a41d7076c275e5af57150ecd09c836cd81e1b`.
The final log has 11 underfull and zero overfull boxes and no blocking
diagnostic. All 32 fonts are embedded and no Type 3 font occurs. Nine
representative changed pages were rendered and inspected without layout
defects.

The detailed record is
`docs/final-author-style-revision-20261110.md`. The PDF remains untagged, so
accessibility remediation remains a filing-stage task rather than a blocker
for the current committee copy.

## 2026-11-10 final readability polish release-validated

The final readability pass is complete on
`editorial/bruno-revision-intake-20261109`. The abstract, acknowledgments, all
six chapters, and the active appendices were reviewed against the project
academic-writing profile. The revision replaces generic or product-style
phrasing with direct statistical statements, tightens empirical qualifications,
and improves paragraph flow without changing research results, source
authorities, models, estimands, citations, or contribution boundaries. The
scientific text contains no AI terminology; the sole AI reference is the
bounded disclosure in the acknowledgments.

The accepted ignored artifact is
`build/release-20261110T084508Z/main.pdf`: 186 US-Letter pages, 4,148,801
bytes, PDF 1.7, SHA-256
`2526bcedfbd154f815217fa188d66eda0110516e5f2cabf3e6d1ea57e3f896aa`.
Release validation passed against the frozen research sources. The final log
has 12 underfull and zero overfull boxes and no unresolved citation, reference,
duplicate-label, rerun, missing-file, or fatal diagnostic. All 32 fonts are
embedded and no Type 3 font occurs. Nine representative changed pages were
rendered and inspected without clipping, collision, or unreadable content.

The detailed record is `docs/final-readability-polish-20261110.md`. This is a
local checkpoint. Nothing from this pass has been pushed, merged into `main`,
or synchronized with Overleaf.

## 2026-11-10 author revision implemented and release-validated

The 22-item author-comments specification is complete on
`editorial/bruno-revision-intake-20261109`. The abstract, introduction, four
research chapters, synthesis, Appendix D summary table, acknowledgments and
AI-use disclosure, and the connected evidence records now implement the
approved revisions. The final abstract is 347 words. The hydrology chapter
states the fixed future-covariate design and its calibration evidence; the
software chapter distinguishes inherited methods from Antonio de Leon's later
package work; the Q--DESN chapter reports exact crossing and PriceFM evidence
without claiming a matched runtime comparison; and the MTI chapter separates
population, generalized-posterior, content-model, and repeated-sampling
statements. All 22 response-matrix items are `IMPLEMENTED_VALIDATED`.

The accepted ignored artifact is
`build/release-20261110T082403Z/main.pdf`: 186 US-Letter pages, 4,149,323
bytes, PDF 1.7, SHA-256
`1e6cdde2f15ac3667f7af001309063751341bc9d32e8d71a956b96edc172508c`.
Release validation passed all repository controls and rechecked 120 immutable
source blobs. The final log has 12 underfull and zero overfull boxes and no
unresolved citation, reference, duplicate-label, rerun, missing-file, or fatal
diagnostic. All 32 fonts are embedded and no Type 3 font occurs. The abstract,
contribution openings, changed empirical passages, synthesis, and Appendix D
summary table were rendered and inspected without clipping, collision, or
unreadable content.

The earlier Bruno response record remains intact: 115 of 116 normalized items
are closed, and `B5-058` remains explicitly deferred because the possible
additional comparator cannot be identified from the handwriting or fixed
sources. This revision does not represent a review of Chapter 4 beyond Bruno's
stated Section 4.4 boundary. The PDF is searchable but untagged; accessibility
remains a filing-stage task rather than a blocker for the committee copy.

This is a local checkpoint. Nothing from this revision has been pushed, merged
into `main`, or synchronized with Overleaf.

## 2026-11-09 post-Bruno final polish release validated

The interrupted final pass has been reconstructed and completed on
`editorial/bruno-revision-intake-20261109`. Manuscript commit
`d5f634aa0abff98f59a5ed920057ff37d752365e` corrects two reader-facing chapter
references, presents the hydrology component equations at body type size,
replaces a small set of generic transitions with direct statistical wording,
clarifies Appendix A's role, and removes the visible hyphenation in the Chapter
5 extensions heading. It does not change results, source authorities,
contribution boundaries, citations, labels, or assets.

The advisor ledger now agrees with the detailed response matrix. Of Bruno's
116 normalized actions, 83 are implemented and validated, 32 were already
satisfied and revalidated, and `B5-058` remains deferred because the possible
“Tony et al.” source cannot be identified. The Chapter 4 review boundary
remains Section 4.4; later sections are not represented as advisor-reviewed.

Fast and release validation pass. The accepted ignored artifact is
`build/release-20261110T010745Z/main.pdf`: 184 US-Letter pages, 4,143,945
bytes, PDF 1.7, SHA-256
`5cae23dfc0b9a9072d5ddc4089d6fe8694e7deab0b39a373b1352e899a75ec38`.
All 32 fonts are embedded and no Type 3 font occurs. The final log has 12
underfull and zero overfull boxes and no unresolved citation, reference,
duplicate-label, rerun, missing-file, or fatal diagnostic. Extracted-text
style scans are clean, and all 14 changed pages were rendered and inspected.

This remains a local checkpoint. Nothing from this pass was pushed, merged
into `main`, or synchronized with Overleaf.

## 2026-11-09 Bruno revision implemented and locally release-validated

The detailed Bruno Sans\'o revision is complete on
`editorial/bruno-revision-intake-20261109`. Chapter 4 through the received
Section 4.4 review boundary was completed in manuscript commit `1af9387`, and
the Chapter 5, Appendix E, and cross-dissertation contribution revision is
fixed in manuscript commit
`967dcaa60f6ab217c6138d8086e3bc9e426b2620`. The latter revision separates the
inherited residual-product content result from the retained-mean contribution,
defines the population target before computation, distinguishes generalized
updating from the Dirichlet-process response model and the repeated-sampling
tolerance statement, and records the complete calibration and validation
design without restoring the full article supplement.

The response matrix accounts for all 116 normalized comments: 83 are
`IMPLEMENTED_VALIDATED`, 32 are `SATISFIED_CURRENT_VALIDATED`, and one is
`DEFERRED_PENDING_SOURCE_IDENTIFICATION`. The deferred item is `B5-058`, whose
handwritten reference to a possible additional “Tony et al.” comparator cannot
be matched to a paper or method in the fixed sources. Young--Mathew and Wilks
remain the verified comparators; no unsupported citation or method was added.
Bruno's received Chapter 4 review still ends at Section 4.4, and the response
record does not represent later Chapter 4 sections as reviewed.

Fast, chapter, and release validation pass against the 120 immutable source
blobs. The accepted ignored artifact is
`build/release-20261110T004025Z/main.pdf`: 184 US-Letter pages, 4,144,577
bytes, PDF 1.7, SHA-256
`379e6436ef1f27d77d1e183eae9a89c4b4d54585f014a10c83933d7c1c60661e`.
All fonts are embedded and no Type 3 font occurs. The final log has 12
underfull and zero overfull boxes, with no unresolved citations or references,
duplicate labels, missing files, rerun requests, or fatal TeX errors. Every
page in the changed front-matter/contribution region, Chapter 5, Appendix E,
and the revised synthesis region was rendered and inspected.

This is a local implementation checkpoint. Nothing in this revision has been
pushed, merged into `main`, or synchronized with Overleaf. Those operations
remain a separate deliberate handoff.

## 2026-11-09 final planning audit for Bruno revision

The detailed Bruno-review intake has received a final planning-only audit.
The controlling specification is
`docs/bruno-revision-integration-plan-20261109.md`; it preserves all 116
normalized actions while replacing the provisional sequence with an exact
source-pinned implementation design. The final classification is 32 items
already satisfied on current `main`, 13 partially satisfied items, 64 open
edits, six edits whose scientific questions are now resolved from the fixed
research authorities, and one continuing source-control gate.

The audit verified that the public tips of the Q--DESN, RQR-GIBBS, and
MTI-EXTENSIONS authorities still equal the frozen commits. It settled the
Q--DESN spectral-scaling, leak-rate, and partially collapsed transition
questions and the MTI profile-estimator, Dirichlet-process, calibration, and
full-range feasibility questions. The possible additional comparator named in
one handwritten comment remains unidentified and therefore is not authorized
for inclusion. The plan now contains the exact dissertation dependency map,
body/appendix compactness limits, a one-row-per-comment response contract,
bounded commit units, source and style invariants, validation commands, stop
conditions, and a definition of done.

This audit changed planning documentation only. No chapter, appendix,
bibliography, figure, table, manifest, computation, research source, or
compiled dissertation artifact was changed, and nothing was pushed, merged,
or synchronized with Overleaf. Implementation begins only after separate
authorization and must start with the response matrix and preflight controls,
not a global rewrite. The fast validation gate passed all 19 tests together
with the research-audit, editorial-audit, import, structure, and diff checks;
source-blob rechecking was not requested because no manuscript import changed.

## 2026-11-09 Bruno detailed review intake and implementation plan

Bruno Sansó's annotated committee copy was received in the existing Gmail
thread and downloaded from its Apple Mail Drop link to the ignored local
advisor-input directory. The 58,778,165-byte, 221-page PDF has SHA-256
`4824065866f8a60c547339e1349b2adeca23a4b459badece319d7395e183d035`.
It contains exactly 36 non-link annotation objects: ten pages covering Chapter
4 through Section 4.4, twenty-one pages covering Chapter 5, and five pages in
Appendix E. Bruno explicitly did not finish Chapter 4 beyond Section 4.4.

The new controlling supplement is
`docs/bruno-revision-integration-plan-20261109.md`. It normalizes every
annotated page into 116 actions: 40 Chapter 4 items, 65 Chapter 5 items, and 11
Appendix E items. Each item has a current-state disposition, recommended
resolution, and acceptance criterion. The audit compares the 221-page reviewed
copy with current `main` at
`11984bfb89b1df1ca882bf7759b605719df4cd0d`; it preserves high-level
corrections already satisfied by the November 9 rewrite and identifies the
remaining notation, theorem, generalized-Bayes, Dirichlet-process,
calibration, validation, contribution, and appendix work.

No chapter, appendix, bibliography, figure, table, provenance manifest, or
compiled thesis artifact changed in this intake. The original review PDF and
rendered annotation pages remain ignored and local. The next action, if this
plan is approved, is to construct the item response matrix and resolve the
source-verification items before editing Chapter 4 through Section 4.4.

## 2026-11-09 final academic-style polish release validated

The complete dissertation received a second bounded prose audit against both
byte-identical version 0.2 academic-writing profiles and the itemized advisor
ledger. The resulting commit is `8f39c1a`. Chapter 3's remaining tutorial-like
example narration is now object-centered; Chapters 2 and 4 name the relevant
predictive scores instead of using leaderboard language; and the Q--DESN, MTI,
and synthesis transitions state the statistical object or population result
directly. Numerical results, equations, citations, labels, inputs, figures,
contributions, source authorities, and evidence qualifications are unchanged.

Fast and release validation pass all 19 tests, including the recheck of 120
immutable source blobs. The accepted local artifact is
`build/release-20261109T230953Z/main.pdf`, a 183-page US-Letter PDF with
SHA-256 `5cc16fe050e59b733e86d9d57051e0645cdce63b2320464cfe6a814e890e7599`.
The final log has 12 underfull and zero overfull boxes, with no blocking
reference, citation, label, file, or fatal diagnostic. Nine affected physical
pages were rendered and inspected. Extracted text contains no drafting or
internal workflow language and no generic promotional prose; the approved
limited-use AI disclosure remains intact.

All received Raquel comments and Bruno's sequencing and Chapter 5 narrative
comments remain satisfied. `B-02` remains `WAITING` because Bruno's detailed
Chapter 4 annotation is still unavailable; this polish does not infer or claim
to implement absent comments. The editorial branch was fast-forwarded into
`main`, and release-bearing commit
`3cb7e978923032329897e410f64108c48ec5ccca` was pushed and verified against the
remote branch identifier. Overleaf must now pull and compile GitHub `main`
independently.

## 2026-11-09 continuation audit after interrupted session

The advisor-revision work was reconstructed from Git history, the controlling
plan, the itemized correction ledger, the release record, and the Gmail review
thread. It had reached a complete release rather than stopping during a
manuscript edit. The working tree was clean; local `main` and `origin/main`
were equal at `c02299e92896b0731c81cd469b396718edfe8313`; and the fast gate
again passed all 19 tests.

The Gmail thread still contains exactly Raquel's attachment message, Bruno's
sequencing message without an attachment, and the candidate's reply. No later
detailed Chapter 4 annotation was found. Consequently `B-02` remains
`WAITING`, and no speculative Chapter 4 edit is authorized by the available
evidence. The controlling plan now contains an execution closeout, exact
work-package dispositions, and the intake procedure to use when Bruno's notes
arrive. No reader-facing dissertation file changed in this continuation audit.

The immediate handoff remains an independent pull and compilation of GitHub
`main` in Overleaf. The next scientific revision begins from the released
baseline only after a new advisor comment or an explicitly authorized source
update is received.

## 2026-11-09 advisor revision released to `main`

The advisor-directed revision is complete on
`editorial/advisor-revision-implementation-20261109`. Hydrology now precedes
the software chapter; the hydrology text and technical appendix use
Corrected-3 commit `c0bfccaa7cec698c016626ee30187f18a56d495c`; the software
chapter omits the duplicated Big Tree analysis and defines its static
shrinkage model; Chapter 1 has been rewritten around four statistical
objectives; and Chapter 5 has been shortened and reorganized around its
population target, calibrated tolerance action, independent evidence, and
proposed extensions.

The abstract, acknowledgments, and synthesis agree with the new order and
current numerical claims. Collaborative contributions are stated collectively
where the available records do not allocate individual tasks. The
acknowledgments include the candidate-confirmed disclosure of limited
AI-assisted debugging and editorial support together with the substantive
exclusions and author-verification statement. Chapter-opening manuscript
notices and internal planning terminology have been removed from the compiled
dissertation.

The item-level record is
`docs/advisor-comments-ledger-20261109.md`. All recorded Raquel items, Bruno's
sequencing and Chapter 5 comments, and the candidate's contribution/style
controls are implemented. `B-02` remains `WAITING`: Bruno's detailed Chapter 4
annotation has not been received, so no line-by-line response to that absent
document is claimed. Chapter 4 nevertheless received a bounded contribution,
terminology, and information-set revision against the current Q--DESN
authority.

The fast validator passes all 19 tests, all four manuscript manifests, 108
citation keys, 189 active labels, 33 retained displays, and 15 active graphic
records. The clean local build is a 184-page US-Letter PDF with no unresolved
citations or references, duplicate labels, overfull boxes, or fatal TeX
diagnostics. The changed introduction, Chapter 5, abstract, acknowledgments,
and synthesis were inspected in the rendered PDF. No research simulation,
model fit, data transformation, or source-repository working tree was changed.

The implementation is recorded in chapter-sized commits `6f7543e` through
`d2e56b9`, followed by release-validation commit `8da8e45`. The release tier
passed against fresh fixed-source audit clones. The editorial branch was then
fast-forwarded into `main` without conflicts or history rewriting, pushed to
GitHub, and checked against the remote branch identifier. The working tree was
clean after that verification. Overleaf pull and compilation remain a
deliberate subsequent handoff; this repository cannot establish that the
Overleaf project has completed that separate operation.

## 2026-11-09 advisor revision intake and source audit (historical)

The 9 November advisor review has been normalized into
`docs/advisor-comments-ledger-20261109.md`, and the controlling implementation
sequence is `docs/advisor-revision-plan-20261109.md`. The two original review
PDFs are stored only in the ignored local `audit-inputs/` area with recorded
SHA-256 hashes. The reviewed PDF contains 221 pages and is treated as the exact
comment baseline rather than reconstructed from a local release.

The thesis `main` branch was clean and fast-forward synchronized with
`origin/main` at `07b8f0d0f2ee6362dc3c8030fbc2152e122f0216` before the planning
branch was created. A separate clean audit clone established
`AntonioAPDL/Evironmetrics----Corrected-3` commit
`c0bfccaa7cec698c016626ee30187f18a56d495c` as the proposed new hydrologic
scientific authority, superseding the dissertation's Corrected-2 source for
future revision. The new article materially restructures and shortens the
source, adds compact external-comparison and calibration evidence, and
resolves or improves many of the hydrology comments; partial items remain
explicit in the ledger.

No advisor correction has been applied to the dissertation. No chapter,
appendix, abstract, acknowledgment, display, bibliography, or provenance
manifest changed in this intake. No research computation was rerun, and
nothing was pushed, merged, or synchronized with Overleaf. Bruno's promised
detailed Chapter 4/5 annotations remain outstanding. The next authorized work
should reorder the hydrology/software chapters, reconcile hydrology against
Corrected-3 plus the advisor overlay, and then shorten the software chapter
before Chapter 1 is rewritten.

The plan and ledger now specify a recommended resolution and acceptance test
for every recorded advisor item. They also add a contribution-dossier phase
covering the fixed current authorities, named prior versions, central
antecedents, candidate-role evidence, and project-specific evidence limits.
The hydrology work package explicitly combines Corrected-3's current science
with only nonsuperseded exposition from Corrected-2. A statistical-style rubric
requires standard terminology and prohibits internal workflow, promotional AI,
or engineering framing while preserving scientifically necessary software and
Q--DESN terminology. These are planning controls only; manuscript content is
still unchanged.

The candidate has now supplied the intended AI-disclosure boundary: selected
debugging support rather than independent research-code implementation; no
statistical-method development, mathematical/proof derivation,
scientific-literature identification/evaluation, or result generation; and
writing support directed to grammar, clarity, and readability. The planning
record reconciles that boundary with documented organizational, editorial,
citation-consistency, build, provenance, and validation assistance and proposes
concise acknowledgment wording for later factual confirmation. No disclosure
has been inserted into the dissertation.

The final controlling revision plan now adds an exact Corrected-3-to-thesis
section crosswalk, bounded numerical-claim controls, a file/ledger dependency
map, work-package coverage for all 65 current controlled items, explicit stop
and recovery rules, and a release definition of done. Its default hydrology
design uses six nonredundant main-body displays and a four-to-six-page technical
appendix with an eight-page exception ceiling and no more than three default
secondary evidence tables. Superseded MCMC and parameter-summary material is
not retained merely because it appears in the current appendix. These remain
planning decisions: no `.tex`, bibliography, asset, manifest, or compiled PDF
has been changed.

A final Gmail recheck on 9 November found no detailed Bruno Chapter 4/5
annotation beyond the already recorded sequencing message. Corrected-3 remains
clean at `c0bfccaa7cec698c016626ee30187f18a56d495c`. Implementation must therefore
begin with a new evidence check rather than assuming that the pending review
will remain absent.

The plan now binds every future prose correction to the byte-identical version
0.2 academic-writing profiles recorded in the Q--DESN legacy and RQR sources
(SHA-256 `b9483cf55e108f5615c203dfff6c0940b7ecc5c001aaad679507004b70352513`).
New control `P-10` raises the current ledger total to 65 items and requires a
four-pass audit for statistical specificity, source fidelity, paragraph
function, sentence rhythm, and preservation of the author's project-specific
voice. Contextual phrase scans are review aids rather than automatic rewrite
rules or AI-authorship detectors. The accurate assistance disclosure remains a
separate requirement. This addition changes planning documentation only; no
reader-facing thesis prose has been revised.

## 2026-11-07 committee-copy finalization validated

The six approved committee-copy actions are complete. A formal scholarly
acknowledgment now identifies the manuscript and collaborators associated with
each research chapter, records the candidate's documented first-author,
corresponding-author, and package-author status, and distinguishes inherited
methods from the jointly authored project contributions. Because the source
records do not allocate theory, software, data, simulation, or writing tasks
among individual coauthors, no such allocation was invented. The candidate's
editable scholarly name now appears as Antonio de Leon, and the malformed
Sansó accents in the chapter notices are corrected.

The abstract is 333 words. All 43 main-text figures and tables retain their
complete body captions but use concise global-list entries. The List of Figures
and List of Tables now occupy two pages each rather than eight and five pages.
The resulting PDF contains 221 pages, including a two-page scholarly
acknowledgment; the scientific chapters, 26-page appendix sequence, results,
display numbers, and numerical claims are unchanged.

The accepted ignored artifact is
`build/release-20261107T062045Z/main.pdf`: 221 US-Letter pages, 15,695,810
bytes, PDF 1.7, SHA-256
`941825216957c896f0c15b1dfebeb1432fde83c69ba1ed657a09af20187a7fb2`.
All 19 tests and all validators pass, including 108 immutable source-blob
checks. The active graph contains 38 TeX files, 216 unique labels, six
migration records, and 24 visual records; all 119 cited keys resolve. The final
log has 26 underfull notices, no overfull boxes, and no blocking diagnostics.
All 24 font rows are embedded and no Type 3 font occurs. Rendered inspection
covered the title and copyright pages, both display lists, the abstract,
acknowledgment, all research-chapter openings, the synthesis and appendix
openings, and both bibliography endpoints. No clipping, collision, malformed
glyph, or reader-facing drafting/automation language was found.

The remaining items are not reasons to delay advisor circulation: the author
must independently pull and compile the revision in Overleaf; committee
approval and signatures remain future actions; material-specific reuse
permissions and any finer task-level contribution statement still require
author/coauthor confirmation; and the final filing PDF remains untagged and
must complete the university accessibility review.

The release-bearing commit
`81a4068005065d79a8945cae751ca6e72f9004d8` was fast-forwarded into
`main` and pushed without force. Local `main`, `origin/main`, and the
directly queried remote branch were equal at that commit with zero divergence.
This documentation-only synchronization record follows the verified release;
the Overleaf pull and compile remain separate user actions.

## 2026-11-07 final appendix curation validated

The advisor-directed appendix curation is complete. The five thematic
appendices remain, but their combined length is 26 numbered pages rather than
52. Appendix A is a two-page statistical concordance; Appendix B retains the
exDQLM posterior, structured LDVB, and synthesis calculations in three pages;
Appendix C retains the source-indexed MCMC and Laplace--delta boundary in two
pages; Appendix D retains the Q--DESN posterior/composite target, computation,
essential sensitivity summary, PriceFM fold design, and GloFAS approximation
in nine pages; and Appendix E retains the MTI proof graph, profile calculation,
calibration, feasibility, and proposed endpoint computations in ten pages.

Only three appendix displays remain: the compact Q--DESN sensitivity table,
the PriceFM fold table, and the calibrated MTI policy table. No appendix figure
remains. Removed display families remain recoverable through the essentiality
map and their recorded Git baseline. Chapter bridges point to specific topical
destinations, and no inactive label is cited by the active manuscript.

The accepted ignored artifact is
`build/release-20261107T051553Z/main.pdf`: 227 US-Letter pages, 15,714,474
bytes, PDF 1.7, SHA-256
`505d326622ae657615cde95e42e7387b7732737d1f9be3ba120cb506ebe42c66`.
All 19 tests and the fast validation gate pass. The active graph contains 37
TeX files, 216 unique labels, six migration records, and 24 visual records.
The final log has 24 underfull-box notices, no overfull boxes, and no blocking
diagnostics; all 24 fonts are embedded and no Type 3 font occurs. Rendered
inspection covered every appendix boundary, all retained appendix tables,
representative proof and equation pages, and the bibliography transition.

An extracted-text scan found no drafting markers, collaboration-tool names,
artificial-intelligence terminology, prompts, or production instructions in
the compiled dissertation. Software and implementation terminology remains
only where substantively required by the statistical software chapter,
numerical methods, or stated research limitations. No research computation,
source repository, data, or fitted object changed.

The content is recorded in five appendix-sized commits, from
`d1a03494c8bab944f4933274cf8d18d3abec63a1` through
`c472f67e91cb2094c46217447cd2b7bad5494d59`. Exact unit dispositions,
historical recovery locations, and rendered-review evidence are recorded in
`appendix-essentiality-map.json` and `appendix-essentiality-review.md`.

The complete appendix-curation release was fast-forwarded into `main` and
pushed without force. Local `main`, `origin/main`, and the directly queried
GitHub branch were verified at
`af016072f27065f358f12c288dba39481b760d20`, with zero ahead/behind
divergence. This documentation-only synchronization record follows that
verified release commit. An Overleaf pull and compile remain separate user
actions.

## 2026-11-06 QDESN authority refresh validated

Chapter 4 and Appendix D now use
`AntonioAPDL/Bayesian-Quantile-Regression-withDeep-Echo-State-Network-Features---Thesis`
at commit `aa613b056b054edd9347eeb4739bd4bce0c92818` as the active QDESN
authority. `Article-Q-DESN---Version-2` is retained only as historical and
computational provenance. The content-bearing dissertation commit is
`b7bb3187f1cbf1e918b0cd1474244c117e36531d`.

The streamflow application now states the unit-weight issued-member target,
the 28 latent future-reference factors and 1,428 issued-member factors, the
retained covariance terms, and the marginal response-quantile forecast. Its
current comparison reports grid aCRPS values 0.7156, 0.7371, 0.8266, and
0.8431 for the four quantile models, compared with 1.02 and 1.18 for the
Gaussian baselines and 1.4360 for raw GloFAS. Q--DESN under AL is 50.2% below
the raw ensemble. The PriceFM application now uses region-specific validation
among Q--DESN and MQ--DESN under AL and exAL, fixed over three 2025 test folds:
the selected DESN mean AQL is 6.687 versus 7.039 for reproduced PriceFM
forecasts, a reduction of 0.352 EUR/MWh (5.0%). The abstract and Chapter 6 use
the same bounded conclusions.

Fresh isolated clones confirmed that the RQR-GIBBS, MTI-EXTENSIONS, exdqlm JSS,
and exdqlm package authorities remain at their recorded manuscript or package
states, so Chapters 2 and 5 required no content change. The Chapter 3 source,
appendix, figure tree, and table tree remained byte-for-byte at their frozen
Git objects. No research code, data, fitted object, cache, simulation archive,
or repository history was imported.

The accepted ignored artifact is
`build/release-20261107T042021Z/main.pdf`: 253 US-Letter pages, 16,235,653
bytes, PDF 1.7, SHA-256
`920f729693533463e1852f76f574232006a78cf64034236ca11ce4294c60ed4c`.
All 18 tests and all repository validators pass, including 108 immutable
source-blob checks. The final log has 25 underfull-box notices, zero overfull
boxes, and zero blocking diagnostics; all
fonts are embedded and no Type 3 font occurs. Five affected pages were
rasterized and inspected without clipping, collision, duplicate captions, or
unreadable displays. The PDF remains untagged.

The content and provenance release was fast-forwarded into `main` and pushed
without force. Local `main`, `origin/main`, and the directly queried GitHub
branch were verified at `61bbf83734eda77d9d69f4e8af063d6b9cfe9220` with
zero ahead/behind divergence. This documentation-only synchronization record
follows that verified release commit. An Overleaf pull and compile remain
separate user actions.

## 2026-10-28 committee-facing copy cleanup

The compiled dissertation now presents only reader-facing material suitable
for circulation to the Dissertation Reading Committee. The title page uses the
official July 2026 UCSC sample wording, `The Dissertation of [candidate] is
approved:`, with unsigned rules for the four confirmed committee members and
the dean. The internal `FORMATTING STARTER` and `Not for submission` banner has
been removed. This is the required unsigned approval-page form; actual approval
still depends on committee signatures and the university process.

The optional acknowledgment section is omitted until the author supplies
approved text. Its former `TODO` instructions no longer appear in the compiled
document. The PDF subject metadata no longer labels the dissertation a draft,
and internal production wording in the introduction and synthesis has been
replaced by reader-facing statements without changing any scientific claim.
Pending contribution/reuse acknowledgments, permissions, signatures, and
accessibility work remain explicit in repository documentation rather than in
the committee copy.

The accepted ignored artifact is
`build/release-20261029T003603Z/main.pdf`: 253 US-Letter pages, 16,490,993
bytes, PDF 1.7, SHA-256
`9e66646575830c2c363dba98f5602dcec87658bfd6ec01d132d7558fdb0e0149`.
All 18 tests and the chapter validation gate passed. The final log has 25
underfull-box notices, zero overfull boxes, and zero blocking diagnostics; all
32 font rows are embedded and no Type 3 font occurs. A full extracted-text scan
found none of the targeted drafting or production markers. The title,
copyright, abstract-opening, and Chapter 1 opening pages were rasterized and
inspected without clipping, collision, abnormal spacing, or missing content.
The PDF remains untagged, so this is a committee-facing copy rather than the
accessibility-validated filing artifact.

The release-bearing commit
`c8d255c4c1536ec9e6968691dc0d5429efef139f` was committed directly to
`main` after confirming zero remote divergence and pushed to GitHub by a
fast-forward update. No merge commit was required. This documentation-only
synchronization record follows that release commit; the Overleaf pull and
independent compile remain separate user actions.

## 2026-10-28 dissertation title and copyright selected

The final title is **Statistical Inference for Conditional Quantiles and
Fixed-Content Intervals: Models, Computation, and Applications**. It is derived
from the dissertation-level abstract and the four implemented research
chapters: conditional-quantile models unify Chapters 2--4, fixed-content
interval inference identifies Chapter 5, and the subtitle accurately covers
the methodological, computational, and applied contributions without recasting
the dissertation as engineering or artificial-intelligence research.

The degree field remains `STATISTICAL SCIENCE`. This is not an inference from
the department name: both the candidate's Fall 2021 entry-year catalog and the
current catalog name the degree Statistical Science Ph.D., and the July 2026
filing guide lists Statistical Science as an authorized title-page discipline.
The title page now has no unresolved bibliographic field.

The author selected the standard copyright notice. Page ii now displays
`Copyright ©`, the official author name, and `2026` in the current UCSC sample
arrangement. This notice does not assert that the optional ProQuest copyright-
registration service has been purchased. Personal and required reuse/
contribution acknowledgments remain unwritten, and dissertation approval and
signatures remain future actions. The later committee-copy cleanup above keeps
those items in the internal status record without printing a drafting banner.

The fresh release gate passed all 18 tests and rechecked all 102 immutable
source blobs. The accepted ignored artifact is
`build/release-20261029T001526Z/main.pdf`: 254 US-Letter pages, 16,491,932
bytes, SHA-256
`9ef215b006fe4c845b9e1941e04c39258f6d9374d3d1ac99b343d4e65c1722c8`.
It has zero overfull boxes or blocking diagnostics, all 32 font rows are
embedded, and no Type 3 font occurs. Rendered inspection of the title,
copyright, and abstract-opening pages found no clipping, collision, malformed
glyph, or inconsistent identifying text. The PDF remains untagged.

The release-bearing commit
`7e890a16d622120b21b0f6da233f16f710d8ad30` was committed directly to
`main` after confirming zero remote divergence and was pushed to GitHub by a
fast-forward update. No branch merge was necessary. This documentation-only
synchronization record follows that release commit; an Overleaf pull and
independent compile remain separate user actions.

## 2026-10-28 Fall 2026 filing metadata confirmed

The signed doctoral-degree application confirms the university-record name,
Statistics department, Ph.D. application, and Fall 2026 conferral term.
Graduate Division's 2026-10-15 candidate instructions require the title-page
date `December 2026` and identify the dean block as `Donald Smith`, `Interim
Vice Provost and Dean of Graduate Studies`. The attached formatting-revision
guide confirms that the dean's title belongs below his name, the ProQuest copy
must be unsigned, and the separately emailed approval page must contain all
committee signatures on one page. `metadata.tex` now uses these exact date and
dean fields. Private identifiers, addresses, signatures, and email contents
were not copied into the repository.

The current July 2026 Dissertation and Thesis Preparation Guidelines were
also inspected. They retain the implemented margins, pagination, ordering,
abstract, and bibliography rules and list Statistical Science as an approved
Ph.D. discipline. The personal MyUCSC degree field itself was not present in
the reviewed email attachments, so a final record comparison remains prudent.

Committee correspondence confirms the defense for Monday, November 30, 2026
at 10:00 a.m. Pacific and records a planned complete-dissertation delivery on
Friday, November 6. That interval is 24 days, shorter than the catalog's stated
minimum of one month. No reviewed record expressly waives or interprets that
rule; Statistics Graduate Advising or the appropriate program authority should
confirm the schedule in writing.

The exact dissertation title was not present in the degree application,
committee nomination, filing instructions, defense scheduling thread, or
other located correspondence. The later author-selected title and copyright
entry above supersedes this historical open-title state. Dissertation
approval/signatures, required reuse/contribution acknowledgments,
material-specific permissions, and the tagged-PDF accessibility review remain
open. The later committee-copy cleanup above supersedes the visible draft mode
used for this historical release.

The full release gate passed all 18 tests and rechecked all 102 immutable
source blobs from fresh temporary no-checkout audit clones. The accepted
ignored artifact is `build/release-20261028T193327Z/main.pdf`: 254 US-Letter
pages, 16,491,675 bytes, SHA-256
`b46b49ed32b6d5f70e4caf44695cf1181b0e0f952dfdf6d3e088f3f57db91672`.
It has zero overfull boxes or blocking diagnostics, all 32 font rows are
embedded, and no Type 3 font occurs. The rendered title page was inspected and
the confirmed date/dean block is legible without clipping or collision. The
PDF remains untagged.

The release-bearing commit
`11834fdefed023de98063b93ea10ef0eb67f562e` was pushed to GitHub `main` by a
fast-forward update after confirming zero remote divergence. This
documentation-only synchronization record follows that commit. An Overleaf
pull and independent compile remain a separate user action.

## 2026-10-28 Dissertation Reading Committee confirmed

The official revised Dissertation Reading Committee was approved by Graduate
Division and updated in AIS on 2026-10-09; Statistics Graduate Advising
forwarded the confirmation on 2026-10-12. The approved nomination lists Raquel
Prado first as chair, followed by Bruno Sansó, Paul Parker, and Athanasios
Kottas. `metadata.tex` and the draft title-page committee block now use those
names and that confirmed chair role.

This administrative update does not assert that the dissertation itself has
been approved. The official dissertation title, signatures, acknowledgments,
ORCID, reuse permissions, and tagged-PDF accessibility review remain open.
At this historical release, `\StarterDrafttrue` therefore remained active. The
later filing-metadata and committee-copy entries above supersede its then-open
fields and visible draft mode.

The release gate passed all 18 tests and all 102 immutable source-blob checks.
The accepted ignored artifact is
`build/release-20261028T192313Z/main.pdf`: 254 US-Letter pages, 16,491,666
bytes, SHA-256
`00b19e103360973e89ab490fdc7dae7849c6078fe0c9c269d50332f55cbeb2cf`.
It has zero overfull boxes or blocking diagnostics. The title page was
rasterized and inspected; the four committee names, chair designation, accent,
rules, margins, and unresolved-field notice are legible and correctly placed.
The release-bearing update was fast-forwarded into `main` and pushed without
force. Local `main`, `origin/main`, and the directly queried GitHub branch were
all verified at `4864f55afde300541b5fb6d6b9bccd921f01ce2c` with zero
ahead/behind divergence and a clean worktree. This synchronization note is the
only tracked follow-up to that verified release commit.

## 2026-10-28 final comprehensive polish released and synchronized

The final reader-facing polish is implemented on
`editorial/final-dissertation-polish-20261028` from the verified `main` and
`origin/main` baseline
`6541686e44891982dbc4591ed11558d2f87ccc9a`. The controlling audit and exact
intervention are in `final-dissertation-polish-plan.md`. The plan,
deduplication, and bounded prose/ledger commits are `9c63586`, `00915a4`, and
`4b63ff9`, respectively.

The revision removes the four repeated research-chapter overview sections and
two redundant computational bridge sections, preserves the unique inputs,
historical labels, and appendix links they contained, and replaces remaining
tutorial or generic implementation phrasing with exact statistical
exposition. The Chapter 3 exAL stochastic representation is now displayed and
readable. Four active source-level figure descriptions were checked against
the rendered displays. No scientific result, equation, theorem, table or
figure value, evaluation design, citation set, attribution, or source snapshot
changed. Appendices A--E remain 52 numbered pages.

The clean release gate passed 18 tests, rechecked all 102 immutable imported
Git blobs, resolved all 116 cited keys, and covered 43 active TeX files, 257
active labels, six migration records, and 30 active visual records. The
accepted ignored artifact is
`build/release-20261028T190946Z/main.pdf`: 254 US-Letter pages, 16,491,650
bytes, SHA-256
`28898586b38c3db7ccc4c16d88fd846bdb0578aef0f3fe0fa9bb5d679e1300e7`.
It has zero overfull boxes or blocking diagnostics, 25 underfull-box notices,
32 embedded font rows, and no Type 3 font. Twenty-one representative release
pages passed rendered inspection. The PDF remains untagged.

The official title, dean/date fields, acknowledgments, ORCID,
granular candidate/coauthor roles, material-specific reuse permission, and a
modern tagged-PDF accessibility check remain open. The feature branch was
fast-forwarded into `main` and pushed without rewriting history. The initial
post-push check resolved local `main`, `origin/main`, and GitHub `main` to
`8ebd827b6fdefea70a6ad7282a23ca86cb22ae94`, with zero divergence and a clean
worktree. This documentation-only synchronization record follows that release
commit. An Overleaf pull, compile, and rendered review remain a separate user
action.

## 2026-10-28 essential-appendix revision complete

The advisor-directed appendix revision is implemented on
`editorial/essential-appendices-20261028` from the accepted thesis baseline
`37b9da0fdb16168dff07efdc9454886f8467f6cd`. The controlling specification is
`essential-appendix-revision-plan.md`; the unit-level decisions and recovery
paths are in `appendix-essentiality-map.json`. All 340 mapped units are marked
`IMPLEMENTED`: 104 were retained, 161 condensed, 16 summarized, and 59
deactivated from the compiled graph. Historical migration, display, import,
accessibility, and source records remain intact.

The five chapter-linked appendices remain in place, but now occupy 52 numbered
pages (175--226) instead of 204. Appendix A uses four pages, Appendix B six,
Appendix C three, Appendix D 21, and Appendix E 18. The complete dissertation
is 261 pages rather than 414. Appendix D retains exactly eight claim-bearing
supporting displays; Appendix E retains exactly five. Complete result decks,
repeated standard algebra, software-maintainer inventory, and development
diagnostics no longer interrupt the compiled dissertation, while their source
history and recovery locations remain recorded.

The body-to-appendix links now point to topical sections. The three principal
Chapter 5 results retain authoritative statements in the chapter and proof-only
destinations in Appendix E; four supporting formal results retain complete
statements and proofs. The direct Dirichlet-process content result is stated as
the exact Beta law with its interpretation. No inferential target, likelihood
interpretation, theorem scope, numerical result, attribution, or evidence
strength was changed. Proposed MTI regression and dynamic extensions remain
explicitly theoretical and unvalidated.

The full release gate passed with 18 unit tests, all 102 immutable imported
source blobs rechecked, 43 active TeX files, 257 unique active labels, six
migration records, 30 active visual records, and all 116 cited keys resolved.
The accepted ignored release is a 261-page US-Letter PDF with zero overfull
boxes or blocking citation/reference diagnostics. All 32 reported font rows
are embedded and no Type 3 font occurs. Systematic rendered inspection covered
appendix openings, retained tables and figures, the Appendix E ending, and the
bibliography transition. Exact artifact details are in `VALIDATION.md`.

No research computation was rerun and no research repository was modified.
At the end of this historical appendix-only stage, push, merge, GitHub
synchronization, and Overleaf synchronization had not yet been performed; the
newer lifecycle state is recorded above.

## 2026-10-27 final reader and statistical revision

The advisor-directed final reader revision is implemented on branch
`editorial/final-reader-statistical-revision-20261027` from clean baseline
`f82c7bce192d51dbc686070533647780cacbd5dc`.  The controlling plan and exact
implementation record are `final-reader-statistical-revision-plan.md` and
`final-reader-statistical-revision-implementation.md`.

The six-chapter architecture and four research projects are retained.  Chapter
2 now emphasizes statistical computation and software rather than an API
manual; Chapter 3 discloses the globally specified retrospective design;
Chapter 4 discloses its development-informed simulation selection and the
dependence among origin--horizon pairs; Chapter 5 has one narrative and one
discussion, with detailed regression/dynamic derivations represented once in
Appendix E; and Chapter 6 compares evaluation maturity across projects.  The
duplicate MTI sign error and malformed appendix references are corrected.

Appendix displays remain active and locally referenced but no longer dominate
the global lists of figures and tables.  The final release gate passed on a
414-page US-Letter PDF; the abstract begins on Roman page xxii rather than
xxxviii in the accepted 2026-10-26 artifact.  The release rechecked all 102
immutable source blobs, has no blocking diagnostics or overfull boxes, embeds
all 52 reported font rows with no Type 3 font, and passed targeted rendered-page
inspection.  The accepted ignored artifact and exact hash are recorded in
`VALIDATION.md`.  No research computation was rerun and no source repository
was changed.  The revision was merged and pushed to GitHub `main` through
`bb9d346061c598f802a4827683499892083e306a`, and the remote branch tip was
verified.  A deliberate Overleaf pull, compile, and rendered review remain a
separate handoff.

## 2026-10-26 current-research refresh

The current remote default branches were compared with the dissertation's
prior working sources in isolated audit clones. Q--DESN advanced from
`757522d` to `483e6ed`, RQR-GIBBS from `73887b9` to `4223c6a`, and the
`exdqlm` article from `d5534e9` to `98cec59`. Environmetrics,
MTI-EXTENSIONS, the `exdqlm` package, the San Lorenzo reproducibility source,
and the corrections repository are unchanged.

The manuscript-only refresh is implemented on
`refresh/current-research-20261026`. Chapter 4 now uses the current Q--DESN
article, including the 300-target primary evaluation, 500-target sensitivity,
MQ--DESN crossing/score distinction, Search III GloFAS evidence, and the
114-case PriceFM comparison. Chapter 5 now uses the calibrated profiled MTI
procedure and its independent validation instead of the older TCSP framing;
the unchanged regression/dynamic extension remains explicitly proposed.
Chapter 2 now reflects the `exdqlm` 1.1.2 rerun and its nine current figures.
The current main texts remain reader-facing chapter spines, while detailed
derivations, proofs, algorithms, and supporting diagnostics remain in the
linked appendices.

The projection is hash guarded and recorded in
`current-source-refresh-audit.md` and `source-refresh-20261026.json`. It
imports only manuscript prose and active display dependencies; research code,
data, fitted objects, caches, simulations, histories, and full output archives
remain external. Original research working trees were not modified. Public
source and claim records have been reconciled. The full release gate and
rendered inspection passed on a 439-page US-Letter PDF with SHA-256
`92e4c36c451ecfceca2e0674e7d904f40f9b63e863f5799ba4b310dc262391d1`;
the final log has zero overfull boxes or blocking diagnostics, and all fonts are
embedded with no Type 3 font. The refresh was merged into `main` through
`98acf4758b65f37b7676cbbcba78d05abde4f6ff`; GitHub remote verification and
the deliberate Overleaf pull remain separate handoffs. Material-specific reuse
permission and granular coauthor-role confirmation remain open.

## 2026-10-08 reader-first restructuring implementation

The author approved all sixteen defaults and the fixed eight-source evidence
set in `reader-first-restructure-plan.md`. The reader-first restructuring is
implemented, release-validated, and merged into GitHub `main` through merge
commit `a3ad55e587bfbbd8e5075fb9829fdb1a714421fe`. The work began from
`c93d7b3ed9c228811b6b79f13a90b312319b9cf3`; the focused branch remains on the
remote as a recoverable review record.

The approved planning baseline is `c93d7b3ed9c228811b6b79f13a90b312319b9cf3`;
the scientific-content baseline
remains 0c394122549e903b19edc8014709a6f4318bee26. The accepted before-state
artifact remains the recorded 344-page release with SHA-256
30b4e0bb3c3230544e941f7eae82dcabb44f08e9283ae9809aaade45196c9900.

The six-chapter reading sequence is retained. Fourteen mapped technical units
have been moved from Chapters 2--5 into one compatibility-reviewed concordance
appendix and four project appendices. Body bridges retain the target, central
model, principal evidence, interpretation, negative findings, and limitations.
The move is mechanical and manuscript-first; no research computation or source
repository was changed.

The clean release build succeeds at 361 US Letter pages: the reading body ends
at numbered page 203, Appendices A--E occupy numbered pages 204--322, and the
bibliography remains last on numbered pages 323--333. Hybrid
static/compiler-recorded validation covers macro-expanded inputs, 421 active
labels, all 14 migration records, and all 33 active visual descriptions. The
release gate rechecked all 102 immutable source blobs, and the targeted
chapter/appendix/bibliography boundary render review passed. The exact artifact
and checks are recorded in `VALIDATION.md` and
`reader-first-restructure-implementation.md`.

Muscat's TeX Live 2018 PDF remains searchable but untagged. No modern TeX,
veraPDF, Acrobat, or other conformance checker is available on the server, so
WCAG 2.1 AA is not claimed. The complete visual-description ledger is ready for
a modern tagged build and external/manual accessibility review. All source,
rights, attribution, and external-computation controls remain in force. The
remaining immediate handoff is an explicit Overleaf pull and compile; pushing
GitHub does not itself update or verify an Overleaf artifact.

As of 2026-09-16: the muscat research-source audit and manuscript-first
structural conversion are complete. The conversion was merged into GitHub
`main` at `5def110d009545551e89b7efc9746c61122e8918`; the author reports that
the GitHub-to-Overleaf handoff worked. No Overleaf build log or artifact has
been independently inspected. Material-specific reuse permission remains
unverified and is not implied by that distribution event. The read-only
scholarly audit and the scientific/editorial revision of Chapters 2--5 are
complete and merged through the global prose/typography pass at `2310613`.
The substantive dissertation introduction, synthesis, and 319-word abstract
are complete. The clean release-tier build, independent PDF audit, and
systematic rendered-page review pass. This audit record is the final GitHub
handoff unit; no Overleaf build or artifact was independently inspected.

## Completed

- Established and validated the muscat thesis checkout; after adding the fourth
  project placeholder, the 22-page starter builds cleanly apart from its
  documented legacy-class caption warning.
- Created local branch `setup/muscat-audit-20260915` and checkpointed the setup
  and audit-plan state at `cdd06d7`. No push, merge, publication, or Overleaf
  synchronization was performed.
- Executed the approved audit against full Git clones of the five nominated
  sources and three claim-driven dependencies. Fixed commits, document IDs,
  inventory metrics, validation runs, and inclusion/rights states are in
  `../source-manifest.json`.
- Produced `research-audit.md`, `research-audit-validation.md`,
  `claim-evidence.json`, `chapter-plan.md`, and the pending-decision record
  `research-decisions.md`; normalized the ignored local manifest and added a
  safe exact-commit clone helper plus audit validator.
- Reconciled the current manuscript author lists and contribution paragraphs.
  Recorded the author-supplied official name, scholarly name, and cross-source
  identity mapping; converted the chapter plan from three units to four
  project chapters.
- Added `manuscript-integration-plan.md`: a manuscript-first conversion design
  that preserves each article as the chapter baseline, integrates unique
  supplement material into the corresponding body sections, imports only
  selected final display assets, and keeps code/data/computation external.
- Recorded the author's approval of all seven conversion defaults and created
  local branch `integration/manuscript-first-20260915`.
- Added `scripts/import_manuscripts.py`, which reads exact Git blobs at the five
  approved audit commits, generates the four chapters, integrates supporting
  sections, copies only recursively referenced final displays, namespaces
  labels/citations, and creates one consolidated bibliography.
- Added four `docs/imports/*.json` records covering nine source manuscripts,
  96 top-level section dispositions, and 102 imported records. The 93 display
  dependencies contain only final PDF/PNG figures and TeX table/alias
  fragments; every material-specific rights record remains `UNVERIFIED`.
- Reconciled the post-handoff lifecycle state. GitHub/Overleaf distribution is
  now recorded separately from reuse rights, and the author's Overleaf report
  is distinguished from an independently inspected build.
- Replaced byte-identity coupling with a two-layer provenance model: immutable
  import-baseline hashes remain in `docs/imports/*.json`, while current editable
  derivatives and revision IDs are tracked in `docs/revision-ledger.json`.
- Made the manuscript importer check-only by default and restricted explicit
  baseline regeneration to a clean `regenerate/*` branch with unchanged
  baseline destinations.
- Repaired lifecycle validation with cross-state invariants and focused tests;
  both audit validators now pass under Python 3.11, including rechecking all
  102 immutable source blobs against the retained audit clones.
- Completed the post-import scholarly audit: 29 prioritized issues, a common
  terminology/notation map, 11 bibliography reconciliation groups, and
  explicit dispositions for all 95 displays are recorded in the connected
  editorial ledgers.
- Completed the global integration decisions: retained the four-project
  architecture, adopted the common terminology boundaries, and implemented
  all 11 bibliography reconciliations.
- Completed the Chapter 2 dissertation revision and all 19 of its display
  dispositions. The chapter milestone build and representative page inspection
  passed.
- Completed the Chapter 3 hydrologic-application revision and all 21 of its
  display dispositions. Predictive-band terminology, the five-origin evidence
  boundary, and the distinct 28-day and common 8-day horizons are explicit.
  The chapter milestone build and representative page inspection passed.
- Completed the Chapter 4 Q--DESN revision and all 36 of its display-ledger
  records. The chapter now places Q--DESN before its Gaussian baseline,
  integrates source support by topic, and retains the simulation, VB--LD,
  GloFAS, and PriceFM qualifications. The chapter milestone build and
  representative page inspection passed.
- Completed the Chapter 5 RQR/MTI revision and all 21 display decisions. Each
  central theorem/proposition now has one authoritative statement and attached
  proof; empirical-balance, validation, and pharmaceutical evidence is
  integrated by topic. TCSP proof limits, generalized-Bayes distinctions, and
  the theory-only status of the regression/dynamic extensions are explicit.
  An inherited opposite-sign midpoint tilt formula was corrected against the
  authoritative root form and score equations.
- Completed the cross-chapter prose and typography pass. Blanket `scriptsize`
  rules were removed from tables and algorithms, 36 Chapter 4 equation groups
  were restored to ordinary display size, and only the dense API table,
  Chapter 3 algorithms, selected wide tables, and one Q--DESN state recursion
  retain locally justified compact sizing. Wide formulas were line-broken.
  The 323-page milestone build has no overfull boxes or oversized floats, and
  targeted rendered-page inspection found no clipping or collisions.
- Replaced the Chapter 1, Chapter 6, and abstract placeholders with a target-
  first common framework, an evidence-bounded comparison of all four projects,
  and a 319-word global abstract. The framing preserves the distinctions among
  conditional quantiles, synthesized response distributions, loss-defined
  endpoints, and tolerance actions; it also retains collective attribution and
  the documented negative or mixed empirical findings.
- Added a compact pre-submission authorship/version/reuse matrix to
  `research-decisions.md`. Granular individual roles, exact publication status,
  coauthor/publisher permissions, and committee acceptance of the software
  chapter remain explicit confirmations rather than inferred facts.
- Corrected the only Type 3 font found in the assembled dissertation. The
  immutable PriceFM source figure remains preserved; the thesis uses a recorded
  vector-outline derivative with identical plotted content. The full PDF font
  audit now finds no Type 3 or Type 0 fonts.
- Completed the final release audit from an empty timestamped output directory.
  The exact 344-page PDF has no unresolved citation/reference, duplicate-label,
  missing-file, overfull-box, Type 3/Type 0, unembedded-font, page-size, text-
  envelope, or footer-placement failure. Front matter, every chapter boundary,
  and both bibliography endpoints were rasterized and inspected.
- Removed a stranded final DOI-only bibliography page by changing only the
  inter-entry separation from 12 pt to 11.5 pt. Entries remain single spaced
  with visible near-baseline separation; no reference content changed.
- Added `scripts/validate_manuscript_imports.py`. Against the retained audit
  clones it rechecked all 102 source-blob hashes and passed manifest, destination
  hash, dependency, label, citation, file-type, rights-boundary, absolute-path,
  and secret scans.
- Removed the starter demonstration appendix from the document body; imported
  proofs, algorithms, derivations, validation details, tables, and figures now
  exercise the substantive thesis layout.
- Built the converted dissertation to a 367-page US Letter PDF with all 35
  fonts embedded. The final log has no undefined citations/references,
  duplicate labels, changed-label notices, oversized floats, overfull boxes,
  pdfTeX warnings, or missing files. Exact hash and remaining benign
  line-breaking warnings are recorded in VALIDATION.md.
- Verified all original research checkouts retained their original branch,
  HEAD, and clean state. Exact paths and guards remain in ignored local records.

## Recommendation

Use four project research chapters in final reading order:

1. exdqlm software and computational infrastructure;
2. Environmetrics hydrologic correction and predictive synthesis;
3. QDESN single/multi-quantile methodology with GloFAS and PriceFM evidence;
4. one combined RQR/MTI chapter covering the interval foundation, TCSP, and
   regression/dynamic extensions.

The author has selected this as the working architecture. Committee/advisor
confirmation remains necessary if the software-centered exdqlm chapter is to
count as an independent journal-suitable research unit. The MTI papers remain
combined until the extensions gain independent implementation and evidence.

## Main issues

- RQR's exact scan recursion and a proof matched to the reported closed-window
  TCSP action remain open; narrow the guarantee or complete and verify the
  theorem before drafting that claim.
- The RQR August 13 claim ledger is stale relative to its completed validation.
- QDESN's current corrected-v4, PriceFM, GloFAS, and build checks pass, but a
  historical 14-row joint manifest has 13 mismatches and two Phase 181 scripts
  test superseded manuscript wiring.
- MTI-EXTENSIONS has theory manuscripts but no implementation, numerical
  evidence, tests, provenance manifest, or license at its audited snapshot.
- The exdqlm application/article/package states are 1.1.0, 1.1.1, and 1.1.2;
  the named 1.1.1 article archives are not tracked at the article snapshot.
- Repository evidence now establishes project-level contributions and
  collaborators, but granular candidate/coauthor role allocation and
  material-specific direct-reuse rights remain unconfirmed.
- A final human scholarly read remains necessary. Automated and rendered-page
  review cannot decide whether every transition reflects the candidate's
  intended emphasis or whether all collaborator contribution descriptions are
  complete.
- The final title, committee fields, dean wording, conferral date, ORCID,
  acknowledgments, granular contribution statements, publication status, and
  material-specific reuse permissions remain unresolved. The substantive
  abstract, introduction, and synthesis are no longer placeholders.

## Validation boundary

Bounded isolated checks reached `E3` for source document builds, manifests,
source contracts, and focused tests. The structural conversion validator also
rechecked every imported source blob and destination. The dissertation builds
without access to a sibling research working tree. No full simulation campaign,
selected-model refit, raw-data reconstruction, or complete replication batch
was run; nothing is classified `E4`. See `research-audit-validation.md` and
`VALIDATION.md` for the two distinct validation boundaries.

## Decision gates

- `G0` plan authorization: complete.
- `G1` working inclusion snapshots: sufficient for drafting preparation; final
  submission freezes remain replaceable.
- `G2` identity and project-level contributions: resolved; granular roles and
  direct-reuse rights remain open.
- `G3` four-project architecture: author-directed; committee counting review
  for exdqlm remains open.
- `G4` manuscript conversion: complete, merged into GitHub `main`, and reported
  by the author as synchronized to Overleaf.
- `G5` scientific/editorial integration: complete. Research-chapter revision,
  cross-chapter prose/typography review, dissertation framing, and the release-
  tier technical/visual audit all pass within the stated evidence boundary.
- `G6` reuse and submission clearance: open. Confirm granular roles, reuse
  permissions, committee counting, and administrative metadata before final
  circulation or submission. The existing synchronization is not rights
  clearance.

## Next task

The next restructuring decision is whether to approve the sixteen defaults in
Section 13 of `essential-appendix-revision-plan.md` and identify any appendix
unit that an advisor specifically requires in full. The plan itself does not
authorize scientific or compiler-graph changes. If approved, the first
implementation deliverable is backward-compatible essentiality schema,
validator, and test support with no TeX change, followed by the complete
`appendix-essentiality-map.json`. Appendix C is then the manuscript pilot;
Appendices A and B follow only after its rendered review, and Appendices D and
E remain separate high-risk milestones.

The title/administrative, contribution, committee, reuse, TCSP/MTI, and
publication-status tracks remain open in parallel. Keep collective attribution
until granular roles are confirmed. Any later major reviewed unit must use the
explicit GitHub/Overleaf handoff in WORKFLOW.md and inspect the actual Overleaf
artifact rather than treating synchronization as build parity.

Granular candidate/coauthor roles, committee confirmation for counting exdqlm,
and final publication permissions remain open. Working text must use accurate
collective attribution until those roles are confirmed.

Administrative fields remain unresolved: ORCID, official title/date, committee
roles and applicability, dean/signature/checklist wording, defense and Fall
2026 deadlines, and the applicable AI-use rule. The official long name is Jose
Antonio Aguirre Perez de Leon; the scholarly name is Antonio de Leon.

Future entries should state date, source commits, decisions, changed files,
checks actually performed, evidence still missing, and next concrete action.
