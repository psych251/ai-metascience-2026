# Extraction and conversion rules

**Status: proposed December 28, 2026; to be approved by MCF before any effect is extracted.**

One key effect per project, computed the same way for the original, Phase 1 and Phase 2. These
rules were written from the students' analysis plans, their code, and the original studies'
published numbers, without the staff ratings. They were not written blind to every result: the
reports' text and Changes tables mention some outcomes (including that stephens2012's Phase 2 did not
recover the effect), and pan2023's Phase 2 estimate was seen while checking its files.

## General rules

1. **Key effect.** The key analysis in the student's Phase 1 preregistration, with that student's
   preregistered exclusions for each phase.
2. **Same formula in all three studies.** If the original's published test cannot be computed the
   same way in the replications (for example it pools error over conditions the replication
   dropped), all three use the means and SDs of the two compared conditions.
3. **Conversion code.** `R/parse_stats.R`, copied unchanged from `langcog/251-rescue-projects` at
   `ffde181` (November 16, 2026), which corrects the published version (see `deviations.md`).
   Tests with one numerator df enter as *t* = √*F* with the same error df, because the helper
   scales within-participant *t* and *F* slightly differently (√(*df*+1) and √*df*).
4. **Hedges' correction.** *d* and its SE are multiplied by 1 − 3/(4*df* − 1).
5. **Sign.** Positive means the direction of the original effect.
6. **Reported values.** The value the student reports is recorded next to ours. A difference larger
   than rounding is a mismatch: it is logged, and resolved with the student.

## Direct conversions (11 projects)

| Project | Key effect | Enters as |
|---|---|---|
| castiello2026 | Affiliation, mirror − inverse chatbot | paired *t* |
| galinsky2008 | Conformity index, low − high power | two-group means and SDs (rule 2: the published *t*(38) pools four conditions) |
| jara-ettinger2021 | Model correlation, theory of mind − deductive | paired *t* |
| leahy2020 | Fixation, control − example; main effect in the 2 × 2 | *F*(1, *df*), between |
| pan2023 | Predictions, cycle × condition | one-sample *t* on the contrast |
| patil2018 | Associative memory, preceding old − new judgment | *F*(1, *df*), within |
| sarmien22026 | Contribution to diversity, identity-salient − control | *F*(1, *df*), between |
| schapiro2013 | Parsing at community transitions − elsewhere, all trials | paired *t* |
| stephens2012 | Anagrams, social class × letter, ANCOVA | *F*(1, *df*), between |
| yin2024 | Feeling heard, human − AI label, AI-written responses | two-group means and SDs (rule 2: the published *t*(451) pools four cells) |
| zeelenberg1996 | Risky choice, risky − safe feedback | 2 × 2 counts |

## Projects that need a rule (6)

| Project | Key test | Rule |
|---|---|---|
| bian2018 | Bayesian multilevel logistic regression | *d* = *b* × √3/π, SE = (95% interval width / 3.92) × √3/π: the constant the helper already uses for 2 × 2 counts |
| osborne2026 | Ordinal logistic regression | Same, with the model's *b* and SE |
| wang2026 | Bayesian multilevel logistic regression; the effect is the intercept, choice against chance | Same, with *b* = log odds ratio |
| feng2024 | Wilcoxon signed-rank on participants' differences | *d*<sub>z</sub> from the mean and SD of those differences. The original reports mean ± SEM, so all three match. The Wilcoxon *p* still decides significance |
| pardos2024 | Difference in learning gain, AI hints − control | Two-group means and SDs of gain. The AI arm is ChatGPT in the original and Phase 1, Gemini in Phase 2 |
| stsiampkouskaya2021 | Bayesian path coefficient, more − expected engagement | *d* = β / 0.471, where 0.471 = √(⅓ × ⅔) is the SD of a three-level dummy. β is standardized by the outcome's total SD in all three studies, which the student's check shows is what the paper did. SE from the posterior SD of β |

## RQ1 only (2)

kopf2013 (3 × 3) and sievers2012 (5 × 5 × 2): the key test is an omnibus interaction with more than
one numerator df. It has no direction and the helper returns no *d*. Decided by MCF, December 28.

## Precision (RQ3)

The SE of a standardized effect is almost fully determined by *N* and design, so it cannot show
better measurement. We therefore use the SE of the key effect **in its original units**, and report
the standardized version next to it.

- Precision beyond *N* = log(SE₂/SE₁) − log√(*N*₁/*N*₂); below 0 means more precise than *N* predicts.
- The three logistic projects use the SE of the log odds.
- **Not comparable in original units (2):** leahy2020 (similarity went from yes/no to a 1–5 rating)
  and stephens2012 (new anagrams, 5 minutes instead of 10). These appear only in the standardized
  version. That leaves 15 projects.

## Reproducibility of the originals

Coded as no data / within 10% / outside 10%, for the key effect only. Two sources: the students' own
reports, and the Problem Set 3 checks, which cover 12 of the 19 originals (seven of them twice). All 12 reproduce their key effect within 10%; the other 7
have no open data. Coded in `data/original_reproducibility.csv`.
