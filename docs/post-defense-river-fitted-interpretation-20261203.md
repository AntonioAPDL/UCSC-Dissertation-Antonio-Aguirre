# Post-defense fitted river interpretation

## Scope and decision

This unit completes the fitted-model interpretation planned for the
post-defense river revision. It adds selected-fit evidence that helps a reader
interpret the extended asymmetric Laplace (exAL) shape and scale parameters
and the fitted gauge quantiles without expanding the chapter into a diagnostic
catalogue.

The retained evidence is deliberately narrow:

- posterior medians and central 95% variational credible intervals for the
  source-specific shape and scale parameters at the December 25, 2022 forecast
  origin; and
- one vertically integrated dry/wet display of fitted 0.05, 0.50, and 0.95
  USGS gauge quantile locations.

The long-cycle diagnostic and historical source-discrepancy graphics were not
used. The first is secondary to the fitted-quantile interpretation, and the
available discrepancy graphics do not have current selected-fit provenance.
No river model, state decomposition, simulation, resampling, or forecast was
rerun.

## Fixed evidence

The source authority is `AntonioAPDL/Evironmetrics----Corrected-3` at commit
`c0bfccaa7cec698c016626ee30187f18a56d495c`. The audit checkout was clean before
and after verification. No source-repository file was changed.

| Source input | Source SHA-256 | Dissertation projection SHA-256 |
| --- | --- | --- |
| `artifacts/representative_selected_model_2022_12_25/gamma_summary.csv` | `def2439211e9db70077da9b6bca9c8cb4d375615c6d7c4d6c8121ae0f9c4bf59` | `4de12b2fd81b5894cd2829d92ee0d2e060d1caad910dcded0d4fc7071ee258e4` |
| `artifacts/representative_selected_model_2022_12_25/sigma_summary.csv` | `9c914511690ad29fc5d7e6b86cabc41792f58c35efaf07eba7b6c8fca965f910` | `171770288e8eaf56459fb9059981dcb9fb9cc0d656ed7ab6e3191dec854ff63a` |
| `Figures/manuscript/historical_summary_dry_period.png` | `5e89ea1cd49566adfd8b27cef10723d4babf834178ae8e770bef3996e5e57a78` | byte-identical |
| `Figures/manuscript/historical_summary_wet_period.png` | `c81b3cc77c9a230ac1bfa94430a4820e8046b3eb1bdf730a76de2a624a5f18c4` | byte-identical |

The parameter-table verifier requires exactly 21 rows in each CSV and checks
every displayed median and interval endpoint after rounding to four decimal
places. It can be rerun from a clean source checkout with:

```bash
bash scripts/import_corrected3_hydrology_assets.sh \
  /path/to/Evironmetrics----Corrected-3-audit-clone
```

## Scientific interpretation

The added interpretation is conditional on the selected exAL-M-T1
variational fit at one forecast origin.

- All 21 reported central intervals for the exAL shape parameter exclude
  zero. The intervals are positive for USGS at probabilities 0.05 and 0.20,
  for GloFAS through 0.65, and for NWS at 0.05; they are negative at the
  remaining reported levels for each source.
- Because the admissible range of the shape parameter depends on the target
  probability, signs are compared across levels rather than raw magnitudes.
- The fitted working-likelihood scale is smaller for GloFAS than for USGS and
  NWS at all seven reported levels. For each source it is larger at central or
  moderately upper levels than at 0.05 and 0.95.
- The scale is not interpreted as a predictive standard deviation. Excluding
  the asymmetric-Laplace value of the shape parameter shows that the selected
  fit uses the extra exAL flexibility; it does not establish uniformly better
  forecast loss or calibration.
- The dry/wet display represents fitted gauge quantile locations, which
  combine the shared trend--seasonal state and transfer contribution. The
  source-specific discrepancies enter the product equations instead, so the
  display is neither a discrepancy trajectory nor a decomposition of the
  individual state components.

These qualifications connect the new summaries to the existing forecast
evidence: exAL-M-T1 has the smallest aggregate 28-day CRPS, while AL-M-T1 has
smaller pooled check loss at the three upper reported probabilities, smaller
mean interval scores, and coverage closer to the nominal level.

## Dissertation changes

- Chapter 2 adds Section 2.5.5, *Fitted shape, scale, and quantile
  trajectories*. It interprets the parameter patterns and directs the reader
  to Appendix B.2.
- Appendix B.2 adds normal-size Tables B.4 and B.5. Each cell contains a
  variational posterior median and central 95% variational credible interval.
- Figure B.1 stacks the current dry- and wet-period displays on one page and
  defines the plotted quantiles, bands, units, and operational reference
  lines. The caption does not treat those reference lines as historical stage
  classifications.
- The new subsection begins after the earlier calibration table and
  reliability figure have been placed, avoiding a multi-page interruption of
  its argument.
- Import, claim-evidence, display, accessibility, revision, and appendix
  essentiality records now identify the exact inputs, outputs, scientific
  role, and qualifications.

The substantive manuscript and evidence were committed in
`30ac05c35c11c6e88bce1d9f02e19851ccc66026`; the page-order correction and
final ledger reconciliation were committed in
`1c319ae1ba24f3425d74ceb1b513bf4f6f346ba1`.

## Validation

- `bash scripts/validate.sh --tier fast`: 72 tests passed together with the
  research, editorial, advisor, author-comment, voice/style, Chapter 5,
  manuscript-import, citation, label, dependency, provenance, accessibility,
  and structure controls.
- The fixed-source import verifier passed for both 21-row parameter tables and
  for the byte-identical dry/wet graphics.
- Blue review PDF:
  `build/postdefense-river-fitted-final-blue/main.pdf`, 198 US-Letter pages,
  8,297,272 bytes, SHA-256
  `5e37ecaac4cd36205dc6b8be1eca776e9089080484921c5433da92e6ba32d28f`.
- Black comparison PDF:
  `build/postdefense-river-fitted-final-black/main.pdf`, 198 US-Letter pages,
  8,296,893 bytes, SHA-256
  `998bd57170b33e2029fb812c1d4b013921ad4e1e4079b6046017195151693df0`.
- Extracted layout text is byte-identical between the blue and black PDFs.
  Each log contains ten underfull notices, no overfull box, and no unresolved
  citation, reference, duplicate label, rerun, emergency-stop, or fatal
  diagnostic.
- All 32 fonts are embedded and none is Type 3. The PDF remains untagged under
  the recorded TeX Live 2018 accessibility boundary.
- Physical pages 42--46, 148, and 152--154 of the final blue proof were
  rendered and inspected. The revised results sequence, uninterrupted new
  subsection, appendix bridge, two normal-size parameter tables, stacked
  figure, captions, margins, and page breaks are legible and complete.

This validation establishes the local thesis build and the fixed-source
projection. It does not claim an independent Overleaf build, advisor approval,
remote publication, or broader inferential evidence than the selected fit and
reported forecast experiment provide.
