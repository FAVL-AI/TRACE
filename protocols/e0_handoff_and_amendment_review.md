<!-- Archived 2026-12-13 (Europe/London) by Feynmanbot from Frank's pasted message (t4u). Body below the rule is the pasted text, unedited, from the title line to "No agent has received a dispatch from this workspace." The 48-row manifest is stored separately in e0_48row_manifest.tsv. -->

---

--TRACE • E0 baseline handoff and protocol review

13 December 2026 | Candidate amendment for review | No runs completed

Workstation brief • target 20 December

Question. Does the frozen GNM navigation stack actually declare arrival in the wrong place, in enough distinct environments to evaluate a verifier? Run the baseline alone. Do not tune for more errors. Keep this development cohort outside confirmation.

1. Register six distinct layout families and four feasible start–goal pairs per family. Match geometry, start pose, goal, goal image, seed, dynamics and control limits across the two visual conditions. Define the ambiguous appearance edit before running. If ambiguity changes the goal image, declare this separately. Verify each start lies outside the scoring zone. F01–F06 and S01–S04 are slots until mapped to real assets.
2. Pin Isaac Sim, ROS 2, bridge, code, checkpoint SHA-256, observation preprocessing, model output scale, controller, sensor transforms, map, timeout, contact semantics and randomisation order. Save the manifest and hashes before execution. Confirm actions change the next camera observation. Check contact recording and clock alignment using separate smoke episodes.
3. Name the proposed wrapper GNM-Arrival-v1. Log the first fresh, finite predicted distance at or below a fixed threshold after valid context is available. Declare exactly once, before the next motion command. Fix threshold from documented deployment settings or separate calibration. Record units, context length, evaluation frequency, stale-data rule and comparator. Never use evaluator pose to trigger arrival. A wrapper decision and a physical halt are different events.
4. Freeze goal geometry, robot reference point, radius in metres, inclusion rule, clock tolerance and a tie rule for simultaneous events. For a circular planar goal, classify the first declaration by whether the timestamp-matched ground-truth XY distance is at most the radius. Keep ground truth in a separate scorer. A timeout or protective stop cannot substitute for a declaration. Preserve terminal cause, contact, declaration and final position separately.
5. Log RGB, LiDAR, odometry, transforms, model inputs/outputs, commands and event times so monitors can later replay identical streams. Keep failed runs. Record retries under new attempt IDs linked to the original assignment and disclose them. Exclude no run silently.
6. Return a 48-row accounting, raw-log hashes, launch/config lock, exception log and counts per family and condition. Outcomes are correct, wrong, no declaration, or unscorable. Report wrong/assigned and wrong/scorable declarations. Missing data cannot count as correct. No simulated scores are supplied.

Feasibility rule. At least eight wrong declarations in at least three families plus eight correct declarations warrants test sizing. Treat incomplete telemetry as a data-quality issue first. These counts do not power a methods paper. Otherwise retain the null result and narrow any scripted evaluation to a controlled challenge study. Never pool scripted errors with naturally occurring decisions.

Candidate protocol amendment • decision by 3 January

For each episode freeze a finite rival list generated without ground truth, weights w_r ≥ 0 summing to one and finite pairwise separations δ_ir ≥ 0 before selection. Define D_r(S) as the sum of δ_ir over selected scans. Use

F(S) = Σ_r w_r [1 − exp(−D_r(S)/8)].

The marginal gain for scan j is Σ_r w_r exp(−D_r(S)/8) [1 − exp(−δ_jr/8)]. Every term is nonnegative and decreases or stays equal as S grows. Thus F is normalised, monotone and submodular. Greedy maximisation under a cardinality limit K ≥ 1 achieves at least 1−1/e of the best F under that limit [1]. The worst-rival objective has changed to weighted average coverage. Report lowest rival coverage and include the original max–min heuristic. For a single rival the objective ranks scans exactly as simple top-K separation. Include a multi-rival condition and a plain top-K weighted-separation baseline.

Limits. Two perfectly duplicated observations with δ=8 each raise the one-rival score from 0.632 to 0.865 despite no new information. The score alone does not remove dependence. Collapse redundant time blocks into one fixed representative each before greedy selection and give all matched baselines the same eligible pool. Include shared drift and correlated scan tests. Adding a sliding spacing constraint or updating weights during selection requires separate analysis. The 1/8 has a Gaussian affinity interpretation for squared Mahalanobis separation with shared covariance and conditionally independent observations. Use a surrogate interpretation unless the model is justified. Greedy bounds the achieved gain, not residual classification error.

Verdict. Compare unclipped and clipped per-scan log likelihood ratios only when both likelihoods are specified. Otherwise label them score differences. Preserve raw residuals. Support requires good absolute goal fit and margin against all credible rivals. Challenge requires a well-fitting rival and sufficient opposing evidence. Abstain on ambiguity, unsupported candidates, stale data or excessive clipping. Record cap-hit rates by outcome. Calibrate thresholds on disjoint development layouts. Do not claim Huber minimax robustness for this composite test.

Confirmatory comparison. H1 tests paired wrong-declaration recall against uniform K with the same candidate generator, scorer, eligible scans and K. Include random K and plain top-K. Development false-challenge target 5%. Report actual held-out false challenges, abstentions and per-layout uncertainty. Wrong-case abstentions count as missed detections. With eight correct cases a single false challenge is 12.5%. H2 is exploratory. Compare total cost and p95 latency including retrieval, selection, cache and buffering against cached full history B7 and running localisation B4. A 10 ms cutoff requires a documented system budget. Time B7 by 27 December. Label B7 as our own baseline. Pin Zhang version and reproduce its actual protocol before invoking replication. Keep Claxton B8 labelled as an adaptation if modified.

References and open evidence

1. Nemhauser, Wolsey & Fisher (1978), https://doi.org/10.1007/BF01588971
2. Krause et al. (2008), https://jmlr.org/papers/v9/krause08b.html
3. Huber (1965), https://doi.org/10.1214/aoms/1177699803
4. Claxton et al. (2024), https://doi.org/10.1109/LRA.2024.3483045
5. ROVER, https://doi.org/10.1109/TASE.2026.3684100 — record located, full method comparison pending.
6. Zhang et al., https://arxiv.org/abs/2607.17103 — version-specific comparison pending.
7. ESVNav, supplied identifier 10.1109/LRA.2026.3760726 — unresolved. Obtain publisher record and manuscript before citing.
8. B4 candidate https://github.com/navigation-gridmap/mh_amcl — README inspected. Build and verify on target system before treating as runnable.

This amendment is separate from any pinned protocol. No agent has received a dispatch from this workspace.
