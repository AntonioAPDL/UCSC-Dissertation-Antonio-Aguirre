# Post-defense river discrepancy interpretation

## Scope

This unit implements the third currently authorized river-analysis point:
clarify the source-specific discrepancy process and correct the interpretation
of the fitted gauge quantile trajectories. The author deferred the proposed
origin-specific quantile/Gaussian comparison and the time-varying-shape
future-work note. Neither deferred point is part of this revision.

No river model, forecast, state decomposition, simulation, resampling, or
research-source file was changed. Concurrent research runs were left
untouched. The review-color switch remains active, so the revised manuscript
passages appear in blue in the advisor proof.

## Fixed authority and diagnosis

The scientific authority remains the clean
`AntonioAPDL/Evironmetrics----Corrected-3` snapshot at
`c0bfccaa7cec698c016626ee30187f18a56d495c`. Its state-space observation
equations define

\[
\mu^o_{p_0,t}=\mathbf F_t'\boldsymbol\theta_t+\zeta_t,
\qquad
\mu^j_{p_0,t}=\mathbf F_t'(\boldsymbol\theta_t+
\boldsymbol\delta_t^j)+\zeta_t.
\]

The scalar quantity with a direct conditional-location interpretation is

\[
d^j_{p_0,t}=\mathbf F_t'\boldsymbol\delta_t^j
=\mu^j_{p_0,t}-\mu^o_{p_0,t}.
\]

The seven coordinates of `delta` contain a local level and three
two-dimensional rotations. Interpreting or plotting those coordinates
separately would obscure the aggregate difference that enters the source
equation. The scalar contribution is a latent, time-varying difference on the
transformed-discharge scale. It is not a realized product-minus-gauge error, a
fixed additive bias, or a causal effect.

The audit also identified a contradiction in the active dissertation. The
model equations correctly excluded source-specific discrepancies from the
gauge conditional quantile, but the fitted-trajectory paragraph and
`ART-ENV-010` qualification said that the gauge curves included them. The
source equations and the selected-fit display construction support the former
interpretation: the gauge curves combine the shared trend--seasonal state and
the transfer contribution; discrepancies enter the retrospective and forecast
product equations.

## Plot decision

No discrepancy plot is added. This is a scientific-evidence decision rather
than a formatting preference.

- The committee request made a fitted discrepancy plot optional.
- The fixed Corrected-3 manuscript repository does not retain complete
  selected-fit discrepancy trajectories with uncertainty summaries.
- Its compact diagnostic ledger preserves only terminal lead-28 GloFAS values
  for three of the five origins. It does not provide a complete NWS trajectory
  or intervals. Those partial summaries are not used as dissertation results.
- Historical `DISC/` graphics in an older repository are not tied to the
  current selected-fit authority and remain excluded.

A future plot would require a provenance-locked export of
`F_t' delta_t^j` from the current selected fit, including approximate-posterior
intervals, GloFAS only through lead 28, and NWS only through lead 8. It would
need to identify the intervals as latent-state credible intervals rather than
predictive intervals or realized forecast errors.

## Dissertation changes

1. Chapter 2 now defines the aggregate source discrepancy immediately after
   the observation equations and states how its sign relates the fitted source
   and gauge quantile locations.
2. The retrospective and forecast roles are connected explicitly: paired
   records inform the shared and discrepancy states, issued members enter the
   evolved source equation, and the gauge forecast continues to target a
   location without a source-specific discrepancy term.
3. The fitted dry/wet trajectory paragraph now identifies the shared
   trend--seasonal state and transfer contribution as the components of the
   gauge quantile location. It no longer characterizes those curves as
   containing product discrepancies.
4. `ART-ENV-010` is corrected and `CLM-ENV-011` records the algebraic identity,
   channel distinction, authority, and interpretation boundary.
5. A focused regression test prevents the incorrect fitted-curve description
   from returning and checks the new claim-evidence record.

No figure, table, appendix unit, numerical result, model label, citation, or
source snapshot changes in this unit.

## Acceptance checks

The revision is accepted only if all of the following hold:

- the scalar identity agrees with both conditional-location equations;
- the chapter does not call the discrepancy an observed residual, fixed bias,
  causal effect, or gauge-equation component;
- the fitted-trajectory text and claim ledger agree;
- GloFAS and NWS availability are not extended beyond their documented
  horizons;
- no historical discrepancy graphic becomes active;
- the complete fast gate passes;
- the blue and black builds have identical extracted text and no blocking TeX
  diagnostic; and
- affected pages are rendered and inspected for equation placement, blue
  marking, page breaks, and legibility.

## Validation result

The complete fast gate passes all 74 tests together with the research,
editorial, advisor, author-comment, final voice/style, Chapter 5,
manuscript-import, provenance, accessibility, citation, label, dependency,
and structure controls.

- Blue advisor proof:
  `build/postdefense-river-discrepancy-blue/main.pdf`, 198 US-Letter pages,
  8,312,640 bytes, SHA-256
  `53b95dd79cfa706211cd6b14fcae84acb9aa38152047736596bf25c56aef8bcb`.
- Black comparison proof:
  `build/postdefense-river-discrepancy-black/main.pdf`, 198 US-Letter pages,
  8,312,264 bytes, SHA-256
  `c0212e13e51e6310f7f89b1117a6dcd935ce7774b07465359998eb5887e2a7ea`.
- Extracted layout text is byte-identical between the two proofs, with SHA-256
  `c249385e634c06abce0d3c00371cdb4b37bdab2d227ffc06e140f2e0213f2dc4`.
- Each final log has ten underfull and zero overfull notices and no unresolved
  citation, reference, duplicate-label, rerun, emergency-stop, or fatal
  diagnostic.
- All 32 fonts are embedded and none is Type 3. The PDFs remain untagged under
  the existing TeX Live 2018 accessibility boundary.
- Physical pages 29--45 of the blue proof were reviewed after the new equation
  reflowed the remainder of Chapter 2. The equation, blue revision marking,
  headings, floats, tables, page breaks, and corrected fitted-trajectory
  paragraph are complete and legible.

This local unit does not itself authorize a push, merge, Overleaf
synchronization, advisor circulation, or an independent Overleaf-build claim.
