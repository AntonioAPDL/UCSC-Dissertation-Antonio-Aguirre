# River-display consistency and Appendix B table curation

## Scope

This bounded revision aligns the presentation of Figures 2.2 and 2.3 and
removes the N-M-T1 row from Table B.3 at the author's request. It does not
change a fitted model, forecast, score, interval, source dataset, or research
repository.

Figure 2.2 and Figure 2.3 had different backgrounds because Figure 2.2 was a
new thesis rendering whose forecast region was shaded beige, whereas Figure
2.3 was imported from the article with a white plotting canvas. Their
scientific contents also differ: Figure 2.2 compares the two gauge-based
AL-U-T1 and exAL-U-T1 fits, while Figure 2.3 presents the source-inclusive
exAL-M-T1 synthesis. The two-panel and single-panel structures are therefore
retained, but their background, title, axis, annotation, and reference-line
styling now form one visual system.

## Fixed evidence and reproducibility

The rendering inputs and the source Table B.3 remain fixed to the clean
Corrected-3 authority at commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`. The deterministic renderer still
checks the five input hashes and the dimensions described in
`docs/post-defense-river-comparison-20261203.md`. Two independent renders and
the tracked Figure 2.2 asset were byte-identical, with SHA-256
`ae17dee9e711f164a94b255224c5456094c38d5ba15bf437e66941ca7fdbf376`.

The revised renderer:

- uses a white figure and panel background rather than a beige forecast-area
  overlay;
- uses the same dark-blue title and axis treatment as Figure 2.3; and
- labels the lower- and upper-flow reference lines consistently with Figure
  2.3.

Dates, axes, predictive means, central 95% intervals, observed discharge,
panel definitions, colors for statistical quantities, and all numerical data
are unchanged. The caption of Figure 2.2 remains blue in the review copy only
because it belongs to the current advisor-review revision; the black build
uses the same caption and layout without the review color.

The import helper now applies the author-directed omission of N-M-T1 after
copying the fixed source table and verifies the resulting thesis hash. Table
B.3 has SHA-256
`075f58784ac6db11064000ef1fea49c5223bf32ca2181627fe4ab28517faec42`.
The connected Appendix B sentence now identifies only the retained
extreme-tail sensitivity of exAL-M-T0. This table curation is intentionally
not marked in blue.

## Validation

The implementation commit is
`3a85e080ad49c556a93f5fbabec0cf074db75451`. The complete fast gate passed all
73 tests. The blue review proof is
`build/postdefense-river-display-consistency-blue/main.pdf`: 198 US-Letter
pages, 8,311,979 bytes, SHA-256
`ef118ce5b4f14c9effa61c0620bfaa9863f35540613fa463b0d46699e0bdeb05`.
Its log has ten underfull and zero overfull notices, with no blocking citation,
reference, duplicate-label, rerun, missing-file, emergency-stop, or fatal
diagnostic. All 32 fonts are embedded and none is Type 3; the PDF remains
untagged under the recorded TeX Live 2018 boundary.

Physical pages 37, 39, and 151 were rendered and inspected. Figures 2.2 and
2.3 now share a white background, core typography, statistical palette, and
reference-line treatment while preserving their distinct scientific roles.
Table B.3 remains legible after the N-M-T1 omission. No push, merge, GitHub
publication, Overleaf synchronization, independent Overleaf build, or advisor
approval is claimed.
