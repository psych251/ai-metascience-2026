<!--
Frozen copy of the text used for the class-level OSF preregistration, https://osf.io/4hx8e,
registered November 28, 2026. Captured from the shared Google Doc the same day, with comment
markers removed and Markdown formatting normalized; the wording is unchanged. The OSF record is authoritative; if the two differ,
the OSF record governs.
-->

# Do best-practices extensions improve student replications? Psych 251 class metascience, 2026

*Registered on OSF, November 28, 2026. Draft for class comments, November 10, 2026. Claude Code (an AI agent) wrote an original draft, with extensive edits by Mike and the TAs and then comments from the students. The full plan, with analysis code and simulations, is at https://github.com/psych251/ai-metascience-2026. The sections follow the OSF Preregistration template.*

## Study information

### Authors

Michael C. Frank, the Psych 251 teaching staff (Julio Martinez, Alvin Tan, Daniel Wurgaft), and every student who opts in to the project. Final author list to come.

### Description

In Psych 251 at Stanford (autumn 2026), each student replicates a published experiment online (Phase 1). Then they run a second version of the same experiment with a set of changes designed to incorporate best practices, including some drawn from those recommended in Experimentology, such as more trials, a better measure, comprehension checks, or a larger sample (Phase 2).

Earlier class projects found that about half of student replications succeed (Boyce, Mathur & Frank, 2023), and that 5 of 17 second attempts at failed class replications succeeded (Boyce et al., 2024).

We’re generally interested in whether iteration with AI guidance (and class support) can increase effect sizes in a second “re-” replication study relative to an initial attempt. This is a question of interest because often students will do a replication and be faced with the question of whether to abandon or build on the results of the initial replication (Boyce et al., 2024); perhaps they should use new tools to iterate and seek a more precise estimate of the effect.

### Hypotheses

1. **Replication success.** We estimate how often Phase 2 is judged a successful replication of the original study, compared with Phase 1. We predict a higher replication rate, but this prediction will not be tested statistically because of low sample size.
2. **Effect size.** We predict that the Phase 2 effect, expressed as a proportion of the original effect, will be larger than the Phase 1 effect, because better measurement reduces the noise that shrinks standardized effects.
3. **Precision.** We expect Phase 2 estimates to be more precise than Phase 1 estimates by more than the change in sample size alone would produce, and we estimate by how much.

## Design plan

### Study type

Observational study of class projects. Each project is an experiment, but we do not assign projects to conditions.

### Blinding

Students are not blind to their own results. Course staff rate each phase independently, and Phase 1 is rated before this registration and before any Phase 2 data are collected.

### Study design

Each project has a single “key effect” identified by students (and endorsed by course staff) corresponding to a single statistical result.

Each project provides three estimates of the same effect: the original study, Phase 1 and Phase 2. We compare Phase 2 with Phase 1, pooled over all projects.

Where data are available, we will attempt to reproduce the original study’s effect from their data and will use the corrected estimate if errors are found in the original.

A Phase 2 is informally a "rescue" when Phase 1 failed and an "upgrade" when it succeeded. We treat these as one group and don’t compare due to small sample size. Projects are sorted into the two groups by their Phase 1 result, so they would differ by regression to the mean even if Phase 2 changed nothing.

### Randomization

None at the project level. Within each project, participants are assigned to conditions as in the original study.

## Sampling plan

### Existing data

Some data exist. Phase 1 data for all projects were collected, and seen by students and staff, before this registration. Phase 2 data collection was under way at the time of registration: students began collecting Phase 2 data the week of November 16, 2026, under their own preregistrations, and some had finished. Students had seen their own Phase 2 results, but no Phase 2 data had been extracted or analysed for this project, and no Phase 2 ratings had been made.

### Explanation of existing data

Phase 1 results do not decide which projects are included, but they could affect inclusion in two ways. A student might decide whether to opt in after seeing their Phase 1 result, and the alternative course project (scientific-extension track, track 2), which is excluded here, requires a successful Phase 1. The plan behind this registration was posted publicly before Phase 2 data collection began, in versions dated November 2 and November 10, 2026 (commit history at https://github.com/psych251/ai-metascience-2026). This registration revises that plan, and the revisions were made while Phase 2 data were being collected.

### Data collection procedures

Students typically run their experiments online with Prolific participants (one project uses in-person data collection). For each project we take the key test statistic by re-running the student's analysis code on the anonymized data in their public GitHub repository, and we compare it with the value the student reported. Original effects come from the original papers.

### Sample size

We include all autumn 2026 Psych 251 projects whose students opt in and whose Phase 2 is a best-practices extension. We expect 15 to 20 projects.

### Sample size rationale

The sample is fixed by class enrollment. In simulations with 20 projects, the test for the effect-size hypothesis has about 38% power to detect a Phase 2 effect 30% larger than the Phase 1 effect, so we will report estimates with confidence intervals rather than rely on tests, which will likely be underpowered for all but very large effects.

### Stopping rule

Projects with Phase 2 data by December 14, 2026 are included.

## Variables

### Manipulated variables

No variables are manipulated at the project level. Each student chooses their own Phase 2 changes from five categories (measurement, design, sample, instructions and checks, analysis) and lists them in their report.

### Measured variables

- **Replication score.** All four course staff independently rate each phase 0, .25, .5, .75 or 1 for how well it reproduces the original key result, considering direction, size and significance together, using the rubric from Boyce et al. (2023). Phase 1 was rated at the midterm presentations; Phase 2 is rated at the final presentations. A project's score is the mean of the four ratings, and a score of .75 or above counts as a success.
- **Effect sizes.** The key effect for the original study, Phase 1 and Phase 2, converted to standardized mean differences with Hedges' correction, using the same conversions as Boyce et al. (2024).
- **Reproducibility**. Whether the key effect could be reproduced successfully from data, with outcomes as: no data, reproducibility within 10% of original effect, and non reproducibility (estimate outside of 10% of the original).
- **Precision.** The standard error of each effect, and each phase's sample size.
- **Project features.** The Phase 2 change categories, and the design features coded in Boyce et al. (2023), such as within- or between-participant design and number of trials.

### Indices

- **Effect size ratio:** the replication's effect divided by the original effect. 1 means the original effect size was recovered; 0 means no effect.
- **Change in ratio:** the Phase 2 ratio minus the Phase 1 ratio.
- **Precision beyond sample size:** how much smaller the Phase 2 standard error is than Phase 1's, after removing the part that the change in sample size predicts.

## Analysis plan

### Statistical models

- **Replication success:** the proportion of projects rated successful in each phase, with bootstrapped 95% confidence intervals, and a table of Phase 1 by Phase 2 success.
- **Effect size:** the mean change in ratio across all projects, with a 95% confidence interval, and a one-sided t test.
- **Precision:** the mean precision gain beyond sample size, with a 95% confidence interval.

### Transformations

Effects are signed so that the original effect is positive. If a Phase 2 changes the design in a way that changes the effect-size metric, for example from between- to within-participants, we recompute the Phase 2 effect on the Phase 1 scale where the data allow.

### Inference criteria

α = .05, one-sided for the effect-size hypothesis. We interpret the results mainly through estimates and intervals.

### Data exclusion

We exclude projects with no Phase 2 data, and projects whose key statistic cannot be computed for the original, Phase 1 or Phase 2, and list each with its reason. Within each project, the student's own preregistered participant exclusions apply.

### Missing data

If our re-run does not reproduce the statistic a student reported, we resolve the difference with the student. Every mismatch is reported.

### Robustness checks

- A version that weights projects by their precision, so that noisy projects count for less.
- The median change, and a version excluding originals with very small effects, where ratios are unstable.

### Exploratory analyses

- Outcomes by type of Phase 2 change, and by the Phase 2 to Phase 1 sample-size ratio.
- How open materials and data were and how ambiguous the original paper's procedure was, as qualitative predictors of success.
- Agent reproducibility audits of the original papers' statistics and of the students' analysis pipelines. If students have not already added a reproducibility attempt to their report, we will add this to the analytic pipeline where possible.
- A descriptive comparison with Boyce et al. (2024): the share of failed Phase 1 projects whose Phase 2 succeeded, set beside their 5 of 17. The two studies differ in who ran the second attempt, when, with what budget and with what tools, so we make no formal comparison.
