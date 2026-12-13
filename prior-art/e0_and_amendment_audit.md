# TRACE Paper 1 (CIF-5): audit of E0 handoff and candidate amendment

Audit date: 13 Dec 2026 (Europe/London, GMT). Auditor: Feynmanbot. Every fact below comes from tool output in this session (Crossref, OpenAlex, Semantic Scholar, arXiv API and abs pages, IEEE Xplore page, raw GitHub files, local PDFs) or from a numerical check run here. Inferences are labelled as such.

## 1. Files archived

| File | Check |
|---|---|
| protocols/e0_handoff_and_amendment_review.md | Text from the title line to "No agent has received a dispatch from this workspace." SHA-256 8c68ee55…a7024d. A provenance comment is added on top. |
| protocols/e0_48row_manifest.tsv | 49 lines (1 header + 48 rows). All 49 have exactly 18 tab-separated fields. No duplicate assignment IDs. 24 clean + 24 ambiguous. First row F01-S01-clean, last F06-S04-ambiguous. SHA-256 c54dbdda…8742cb. |

Caveat: the trailing empty cells (13 per row, up to the header's 18 columns) were reconstructed from the header. Only the assignment, family, pair, condition and status values came from the paste.

## 2. Existing evidence (before this audit)

- evidence/citation_verification.json already held Crossref records for ESVNav and ROVER (title, authors, venue; ESVNav "page 1-8"). It held the arXiv entry 2607.17103v2 (Zhang), full-text read status for ROVER (arXiv v2) and Zhang (arXiv v2), and ESVNav as META only.
- prior-art/investigation_3_competitive_novelty.md already concluded that Zhang is the closest mechanism competitor (B7 should be "Zhang-style"), that ROVER must be cited, and that ESVNav content had not been read.
- literature/inv3/ held zhang_2026.pdf (v2 stamp, 19 Oct 2026), rover_2025.pdf (arXiv v2, 13 Sep 2026) and the other raw texts. There was no ESVNav manuscript. I added zhang_2026_v1.pdf.
- The JSON was only appended to, as new key investigation_4. The backup is evidence/citation_verification.pre_inv4.json.bak.

## 3. Open literature items: verified status

### ESVNav: resolved to a real record, manuscript not obtainable
- The DOI 10.1109/LRA.2026.3760726 resolves. Crossref returns 200 and doi.org redirects to IEEE Xplore document 11828227.
- Title: "ESVNav: Evidence Based Stop Verification for Vision-and-Language Navigation in Continuous Environments".
- Authors: Rui Zhang, Chao Qi, Jianqin Yin. Venue: IEEE RA-L, pages 1-8, no volume or issue.
- Crossref record created 2026-12-04T20:08:36Z. Year-only date 2026, which aggregators show as 2026-01-01.
- OpenAlex W7242634985 (created 2026-12-05) has the abstract. It is also on the IEEE Xplore page.
- Semantic Scholar shows the paper as CLOSED access. No arXiv preprint was found. The arXiv title query was rate-limited (429) and WebSearch returned none.
- The abstract describes a plug-in STOP verifier for VLN-CE with a frozen backbone, with two components:
  - Graph Route Support, using a speaker model to check route consistency.
  - Endpoint Grounding, using CLIP to match the panorama to the target description.
- Reported on R2R-CE val-unseen: success rate up 1-3 points on four backbones, ETP-R1 65% to 68%, 84.5-100% rejection precision.
- Status: citable by metadata. The manuscript has NOT been read. Its method is semantic (instruction and language grounded), not a geometric map-based arrival audit. That is an inference from the abstract only.
- Citation hygiene: this "Zhang" (Rui) is a different author group from arXiv:2607.17103 (Yujie Zhang et al.). Cite by title or ID, not "Zhang et al."

### ROVER: full method comparison is possible at method level now
- 10.1109/TASE.2026.3684100 is verified: IEEE T-ASE vol. 23, pp. 8476-8489, 59 references, Crossref created 2026-04-16.
- Open-access preprint: arXiv:2508.13488. v1 was submitted 19 Aug 2025 and v2 last revised 13 Sep 2026. OpenAlex and Semantic Scholar mark it green OA.
- The abstract and method are public and were read in full text (arXiv v2) in Investigation 3. For each loop candidate it estimates the trajectory by pose-graph optimisation, then scores compliance with the trajectory without the loop (the trajectory prior constraint, TPC) and accepts or rejects.
- It targets loop-closure verification in visual SLAM (ORB-SLAM2, VINS-Fusion integration), not arrival declaration.
- Not done: the published T-ASE version was not diffed against arXiv v2. The project page https://rover-lcv.github.io/ returns HTTP 200, but I did not confirm code or dataset release. The arXiv text says code "will be made available ... upon publication".
- Status: a qualitative method comparison against TRACE is possible now. Any numerical or "replication" claim is not.

### Zhang et al. (arXiv:2607.17103): the arXiv versions differ materially, so pin v2 (or v1 explicitly)
- v1 was submitted 2026-07-19T07:15:43Z. Title: "...via Sequential Consensus with Symmetry-Aware Abstention". Authors: Zhang, Guo, Zheng, Fan, Jia, Liu. Comment: 8 pages, 6 figures, 3 tables.
- v2 was submitted 2026-10-19T13:26:15Z. Title: "...by Verifying Proposals Against Competing Explanations". Authors: Zhang, Guo, Fan, Liu, Jia, Yang (Zheng dropped, Yang added). Comment: "Substantially revised version with an updated method and expanded evaluation".
- The competing-explanation mechanism that Investigation 3 treats as the closest competitor exists in v2 only. v1 describes a different method.
- The earlier JSON entry for 2607.17103v2 showed "2026-07-19". That is the v1 date (arXiv API <published>), not the v2 date.
- Local file hashes: v1 PDF ba214959…c26075, v2 PDF 1225814d…903885.
- v2's actual protocol:
  - Task: global LiDAR-to-BIM initialisation using STSL candidates and submaps, with verdicts COMMIT / DEFER / AMBIGUOUS.
  - Evaluation: first commitment on 15 simulated trajectories (Isaac Sim) and 17 real sequences.
  - Scoring: correct means position error under 1 m and heading error under 5° at first commitment. Predictions were sealed before the reference evaluation.
  - Reported results: 10 correct commits and 5 withheld in simulation, against 8 wrong commits for voting alone; 15 correct and 2 withheld in real data, with no wrong commits.
  - No code link was found in the v2 text.
- Consequence: Zhang v2 is not an arrival-verification protocol. B7 can only be "a Zhang-style adaptation", and the word "replication" is unavailable. That matches the handoff's own caution.

### References 1-4: no broken DOIs or URLs
- Ref 1, 10.1007/BF01588971: Crossref 200. Nemhauser, Wolsey & Fisher 1978, Math. Programming 14(1), 265-294.
- Ref 2, jmlr.org/papers/v9/krause08b.html: HTTP 200. "Robust Submodular Observation Selection" (JMLR 9, 2008).
- Ref 3, 10.1214/aoms/1177699803: Crossref 200. Huber 1965, Ann. Math. Stat. 36(6), 1753-1758.
- Ref 4, 10.1109/LRA.2024.3483045: Crossref 200. Claxton et al., RA-L 9(12), 11098-11105.
- All four match the existing JSON records.

### B4 repository: the handoff may point at the wrong fork
- Both navigation-gridmap/mh_amcl and fmrico/mh_amcl return HTTP 200. The GitHub API returned 403 (rate limit), so recency and licence were not checked.
- navigation-gridmap/mh_amcl is titled "MH-AMCL in non-planar environments". It depends on grid_map, octomap and pcl, and subscribes to grid_map_map / octomap_map. Its README run section says "Coomin Soon".
- fmrico/mh_amcl is the planar variant. It subscribes to scan (LaserScan) and map (OccupancyGrid) and has a TurtleBot3 simulation launch. Investigation 3 already tied this one to the PMH-MCL paper.
- Both READMEs say they need ROS 2 Rolling. The E0 stack uses ROS 2 plus an Isaac Sim bridge, so check the distribution mismatch first.
- Recommendation: unless a non-planar map is intended, point B4 at fmrico/mh_amcl, and record the commit hash and distro before treating it as runnable.

## 4. Candidate amendment: mathematical audit

All checks were run (36,240 brute-force subset checks, random instances; plus numerics).

| Claim | Verdict |
|---|---|
| F(∅)=0, 0 ≤ F < 1 | Correct. D_r(∅)=0. |
| Marginal gain Σ_r w_r exp(−D_r/8)(1−exp(−δ_jr/8)) | Correct, for j ∉ S. 0 mismatches. |
| Monotone | Correct. 0 violations. |
| Submodular | Correct. It is a nonnegative weighted sum of concave nondecreasing functions (1−e^{−x/8}) of modular functions D_r. 0 violations. |
| Greedy ≥ (1−1/e) of the best F under |S| ≤ K | Correct (Nemhauser–Wolsey–Fisher). The exact factor is 1−(1−1/K)^K: 1.0 at K=1, 0.75 at K=2, 0.672 at K=5. In 2,000 random instances the worst greedy/optimal ratio was 0.82. |
| Single rival: greedy equals top-K by δ | Correct, and stronger than "ranks as": greedy is exactly optimal there. |
| Duplicate-observation example | Correct. 1−e^{−1}=0.6321 and 1−e^{−2}=0.8647. |
| 1/8 Bhattacharyya interpretation | Correct. For equal-covariance Gaussians D_B=δ/8 with δ the squared Mahalanobis separation, so BC=exp(−δ/8). I checked this numerically: 0.547663 analytic against 0.547663 by integration. Under conditional independence the BCs multiply, giving exp(−ΣD/8). With equal priors the Bayes error is ≤ ½·BC. |

Subtleties worth stating in the text:
1. **The error bound is loose.** At δ=8 the true Bayes error is 0.079 and the bound ½e^{−1} is 0.184.
2. **F maps to a bound on weighted pairwise error, not to classification error.** The bound is ½(1−F) for the weighted average of pairwise bounds, with equal priors and Gaussian, independent assumptions. A (1−1/e) guarantee on F does not give a multiplicative guarantee on that error: (1−F_greedy) ≤ 1−(1−1/e)F_opt. The handoff already says "bounds the achieved gain, not residual classification error". Keep that sentence.
3. **Correlation inflates D_r, not just duplicates.** Take 10 scans with mean shift 1 and equicorrelated noise. At ρ=0.3 the naive ΣD is 10 against a true stacked value of 2.70 (3.7× overcount). At ρ=0.6 it is 6.4×; at ρ=0.9, 9.1×. Collapsing exact duplicates does not remove this. The correlated-scan test is essential, not optional.
4. **Weighted average hides a starved rival.** The weighted average can look high while one low-weight rival gets near zero coverage. That is why the minimum rival coverage must be reported. The max–min objective is hard for greedy (Krause et al. 2008, Theorem 3, as read in Investigation 3).

### Time-block collapse: define it before outcomes (gap)
The handoff says "one fixed representative each" but not how the blocks or the representative are fixed. To keep it from being post-hoc:
- Define blocks on a δ-independent axis, such as odometry-travelled distance and heading change, with a single origin (first valid-context time), a width frozen from the development layouts, and a sensitivity run at shifted offsets.
- Choose the representative by a rule that does not use δ or outcomes, such as the scan nearest the block midpoint. Picking the max-δ scan inside a block re-introduces selection bias (winner's curse).
- Stationary periods should yield one block, not many.
- Time-based blocking over-counts a stationary robot and under-counts fast motion.

### Clipping and abstention
- The Huber/unclipped comparison is correctly gated on both likelihoods being specified. Add that the exp(−δ/8) bound applies only to the unclipped Gaussian score. With clipping, δ is a surrogate and the Bayes-error reading is lost.
- Report cap-hit rate by rival and by outcome, not only by outcome.
- Abstentions need an explicit denominator rule. Report false-challenge rate over all correct cases and over non-abstained correct cases.
- With 8 correct cases, 0 false challenges only supports an upper bound of about 31% (one-sided 95%, 1−0.05^{1/8}=0.312). The 5% development target cannot be confirmed at E0 size. The amendment says this implicitly; state it.

## 5. E0 workstation brief audit

### Solid
- The brief separates a wrapper decision from a physical halt, keeps ground truth in a separate scorer, never uses evaluator pose as a trigger, keeps failed runs, gives retries new attempt IDs, treats missing data as not-correct, and bans pooling scripted with natural errors.
- It also keeps this cohort outside confirmation, and the 48-row structure is consistent: 6 × 4 × 2.

### TSV columns missing or ambiguous (18 columns as given)
Missing, each tied to a brief item:
- Retries: `attempt_id`, `parent_assignment` (item 5), plus a retry reason.
- Declaration: `declaration_count` (the "exactly once" violation check), `gnm_distance_at_declaration` (trigger value), `wrapper_threshold` and units, `context_length`, `declaration_step_id`.
- Events: `physical_halt_time` or `stop_time` separate from `declaration_time`, `first_valid_context_time`, `terminal_time`, `next_motion_command_time`.
- Position: `final_xy` (item 4, "final position" kept separate), `goal_xy`, `goal_radius_m`, `robot_reference_point`, `clock_offset_used`, `tie_flag`.
- Provenance: `manifest_hash` or lock ID (item 2), `scorer_version`, `geometry_hash` separate from `appearance_hash` (item 1: matched geometry must be provable while appearance differs), `goal_image_changed` (flag), `ambiguity_edit_id`, `start_outside_zone_verified`.
- Outcome: `unscorable_reason`, `telemetry_complete`, `exception_log_ref`, `randomisation_order_index`.

Ambiguous existing columns:
- `reference_distance_m` does not say whether it is the timestamp-matched ground-truth XY distance at the declaration. Rename it `gt_distance_at_declaration_m`.
- `contact` has no type (boolean, count, time, or max force).
- `status` has only "UNASSIGNED" defined. Fix an enum (for example UNASSIGNED, ASSIGNED, RUN, FAILED_INFRA, SCORED).
- `outcome` has four values in the brief but no reason code.
- `seed` is one column. Physics, sensor noise and model-inference seeds can differ between conditions.

### Ambiguities that could trip the 20 Dec run
1. **Threshold source.** "Documented deployment settings or separate calibration" is not decided. Calibration must use episodes disjoint from the 48, selected without looking at outcomes, and the value must be frozen before the manifest lock. I did not verify whether the GNM release documents a threshold; check that, and the model's output units, against the pinned checkpoint (GNM output is a temporal distance, unverified here).
2. **What happens after a declaration.** The brief says declaration and halt are different events but does not say what the robot does next, or what ends an episode, for example timeout versus continued motion. That affects contact, final position and terminal cause. Define the post-declaration behaviour and a terminal-cause enum.
3. **Retry policy.** There is no rule for when a retry is allowed. Suggested: infrastructure faults only, decided from the exception log (not from outcome), a fixed maximum, same seed, all attempts disclosed.
4. **Feasible pairs.** "Feasible start–goal pairs" must be checked without running GNM (for example by a planner on the map). Otherwise feasibility filtering is a form of tuning.
5. **Seed matching across conditions.** The ambiguous edit may change rendering, so a single shared seed may not give matched physics or noise. Use separate streams. Pin GPU determinism flags on the RTX 4080 or record the nondeterminism.
6. **Clock handling.** Sim time versus wall time is not stated. Define whether sim steps synchronously with inference. Otherwise the stale-data rule depends on GPU load.
7. **Threshold edge cases.** At-or-below includes equality. State handling of NaN, inf, non-fresh samples, and the first sample after context becomes valid.
8. **Feasibility counting unit.** Clean and ambiguous runs of one start–goal pair share geometry and are not independent. The ambiguous condition is itself a scripted edit. Decide in advance whether ambiguous-condition wrong declarations count toward the "eight wrong in three families" rule, or whether the rule is counted per condition. The brief's own "never pool scripted errors with naturally occurring decisions" points to counting clean-condition errors separately.
9. **Dispatch status.** The brief says no agent has received a dispatch. Nothing here has been run or dispatched.

## 6. Verdict

The mathematics in the candidate amendment is sound: normalised, monotone, submodular, with correct marginal-gain and duplicate numbers, and a correct 1/8 Bhattacharyya reading. The E0 brief is well-structured and conservative. Neither is ready to lock as written. The fixes below are the ones worth making; all four are specification changes, not new experiments.

1. **Extend the TSV schema before the manifest lock (by 20 Dec).** Add the retry, declaration, halt, final-position, scorer and hash fields listed in §5, fix the enums, and rename `reference_distance_m`.
2. **Freeze the open E0 decisions (by 20 Dec).** Threshold source with a disjoint calibration set, post-declaration behaviour, retry rule, GNM-independent feasibility check, seed streams and clock model. Also fix the feasibility-rule counting unit (clean versus ambiguous; run versus start–goal pair).
3. **Define the time-block collapse (by 3 Jan).** Use δ-independent blocks, a δ-independent representative, a fixed origin and width from development layouts, and a shifted-offset sensitivity run. Add an effective-sample-size or correlated-noise statement beside the 1/8 interpretation, and keep minimum rival coverage reported.
4. **Fix reference text (by 3 Jan).**
   - Ref 6 should name "Move First, Commit Later", arXiv v2 (2026-10-19), and say its task is LiDAR-to-BIM global initialisation, not arrival.
   - Ref 7 should be recorded as a resolved, abstract-only RA-L 2026 record.
   - Ref 5 can be treated as full-method comparable via arXiv v2.
   - Ref 8 should be checked against fmrico/mh_amcl versus navigation-gridmap/mh_amcl, with commit hash and ROS distro.
