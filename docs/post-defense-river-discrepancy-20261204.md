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
4. Appendix B gives the posterior mean and variance of the projected
   discrepancy in terms of the smoothed state moments. The accompanying text
   states the source, time, and probability-level comparisons supported by
   that projection and distinguishes it from an observed product--gauge
   difference.
5. `ART-ENV-010` is corrected and `CLM-ENV-011` records the algebraic identity,
   channel distinction, authority, and interpretation boundary.
6. A focused regression test prevents the incorrect fitted-curve description
   from returning and checks the formula and claim-evidence record.

No figure, table, numerical result, model label, citation, or source snapshot
changes in this unit.

## Acceptance checks

The revision is accepted only if all of the following hold:

- the scalar identity agrees with both conditional-location equations;
- the chapter does not call the discrepancy an observed residual, fixed bias,
  causal effect, or gauge-equation component;
- the Appendix B moments agree with the linear projection of the smoothed
  state mean and covariance;
- the fitted-trajectory text and claim ledger agree;
- GloFAS and NWS availability are not extended beyond their documented
  horizons;
- no historical discrepancy graphic becomes active;
- the complete fast gate passes;
- the blue and black builds have identical extracted text and no blocking TeX
  diagnostic; and
- affected pages are rendered and inspected for equation placement, blue
  marking, page breaks, and legibility.

## Author's presentation pass

The author identified several paragraph endings that repeated a definition,
listed interpretations the text had already ruled out, or restated the design
after the comparison was clear. Chapter 2 now defines the discrepancy in one
place, describes synthesis after the separate fits, and ends the December
2022 comparison with the two CRPS values. The fitted-results subsection ends
with what the plotted gauge quantiles contain. The forecast results retain
the differences in CRPS, upper-quantile loss, and interval coverage.

Appendix B.3.2 now gives the discrepancy projection beside the stacked state
definition. Its notation identifies the Gaussian variational marginal for
each probability level. The historical fit supplies smoothing moments
through the origin. Forecast-window moments use the active state and the
issued members available at the origin. The appendix also gives a direct
distinction between this latent quantity and a difference of observations.

Four table notes now define U, M, T1, and T0 consistently with Chapter 2.
The fixed-source importer reproduces the new notes with the existing
numerical entries and the Table B.3 row selection. Figure B.1 uses thesis-set
panel headings above the original graphic regions. The lower and upper flow
guides in Figures 2.2 and 2.3 have different numerical values from the
current-rating stage references in Figures 2.1 and B.1, so the labels remain
specific to each pair.

## Validation before the presentation pass

The complete fast gate passes all 74 tests together with the research,
editorial, advisor, author-comment, final voice/style, Chapter 5,
manuscript-import, provenance, accessibility, citation, label, dependency,
and structure controls.

- Blue advisor proof:
  `build/postdefense-river-discrepancy-blue-final/main.pdf`, 198 US-Letter
  pages, 8,314,613 bytes, SHA-256
  `502876838eddb238166654bb41f96857a4b11609508d40a7154eca6c79a49d24`.
- Black comparison proof:
  `build/postdefense-river-discrepancy-black-final/main.pdf`, 198 US-Letter
  pages, 8,314,048 bytes, SHA-256
  `ae3939b8ab5c567d766b863a477d3206276f72a25c291720ab1f4350e22ecc9b`.
- Extracted layout text is byte-identical between the two proofs, with SHA-256
  `a21039a652b22a4cb905a57580ac43ef4c83b4c48668aa6044bf5eb9a0f64056`.
- Each final log has ten underfull and zero overfull notices and no unresolved
  citation, reference, duplicate-label, rerun, emergency-stop, or fatal
  diagnostic.
- All 32 fonts are embedded and none is Type 3. The PDFs remain untagged under
  the existing TeX Live 2018 accessibility boundary.
- The final source and display review covered the complete Chapter 2 and
  Appendix B argument, with focused rendering of physical pages 29 and
  154--160. The posterior projection remains together on page 155, and the
  appendix ends without an orphan page.

This local unit does not itself authorize a push, merge, Overleaf
synchronization, advisor circulation, or an independent Overleaf-build claim.
