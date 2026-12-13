# Investigation 2 — Locked protocol amendment for TRACE

Saved 13 Dec 2026 (Europe/London, GMT). Source: Frank's Investigation 2 message (conversation turn t2u). This file supersedes conflicting parts of protocols/trace_brief.md; the original brief is preserved unchanged.
Status: research proposal only — no new navigation measurements, no Feynman run, no simulation or robot experiment occurred in producing this amendment.

## 1. Scientific identity (locked)
- TRACE = Trajectory-Based Retrospective Arrival Consistency Evaluation. Working paper title: "Which Observations Matter? Budgeted Retrospective Verification of Visual Robot Navigation Arrivals" (alt: "TRACE — Selective Retrospective Verification of Arrival Decisions in Visual Robot Navigation").
- Research question: can a mobile robot identify incorrect arrival declarations by selectively examining historical sensor observations that best distinguish the intended destination from plausible alternative locations, under a limited compute budget and without deployment-time labels?
- Foundations: aviation/robot integrity monitoring, statistical hypothesis testing, information theory (observation selection), visual place recognition, runtime verification.
- rWiFiSLAM (Wei et al., RA-L 2024, 10.1109/LRA.2024.3390548) is **related literature only**. Lesson retained: unreliable evidence given excessive weight can make fusion worse — must include robust vs unweighted controls. iMag (Wei et al., ICRA 2018, 10.1109/ICRA.2018.8460804): background on motion-based ambiguity removal.
- Rules: no supervisor-dependent novelty; no WiFi/SLAM development; no new platforms; no direction changes per new paper; no SOTA claims without matched evidence; no hardware dependence for first submission; 6-week target, 8-week max.
- Primary competitor (at time of amendment): Claxton et al. 2024 (10.1109/LRA.2024.3483045). Novelty cannot be claimed for historical verification alone.

## 2. Revised TRACE algorithm (5 steps, locked for development)
1. **Offline cache.** Register candidate SE(2) poses (incl. orientation) across traversable map space; precompute compact predicted range descriptors indexed by pose. Record map hash, pose resolution, build time, storage, memory, and error vs direct ray casting. Never use test trajectories to build the index.
2. **Map-only rival retrieval at declaration.** Retain the requested goal region; retrieve diverse rival poses outside it using only the current scan + map index (search beyond registered doors so mid-corridor stops are eligible). Fix retrieval count and spatial suppression on development scenes. Never supply the true rival or select by episode ID (no oracle / truth leakage). Measure top-M pose coverage separately with withheld truth. Abstain on missing alternatives or poor absolute fit.
3. **Reverse SE(2) reconstruction.** For endpoint hypothesis g and odometry poses O: x_i(g) = g · inv(O_t) · O_i (consistent transform convention). Bound history by distance, elapsed time and propagated pose uncertainty; exclude missing transforms; compare clean / biased / noisy odometry; report discarded histories.
4. **Greedy K-scan discriminative selection.** Look up cached descriptors at reconstructed poses. For each history index i and rival r, score squared predicted descriptor separation divided by estimated descriptor variance (incl. motion uncertainty, positive floor). Greedily select K separated indices maximising the smallest cumulative separation across rivals; ties broken by total gain, then recency. Test the two-pose case first. Account for the full search cost.
5. **Detailed comparison and verdict.** Compare actual selected scans with detailed predicted ranges for every candidate using calibrated residual scales and a robust loss (ordinary squared loss as ablation). Small goal error + clear margin over rivals → **Supported**; a well-fitting rival beating the goal by a calibrated margin → **Challenged**; otherwise → **Abstain**. Test all-candidates-wrong cases; robust weighting must not silently suppress all contradictory evidence without triggering abstention.

## 3. Corrected H2 (compute)
The realised trajectory and rival set are unknown offline: precompute map features, not the ranking. Measure full end-to-end online cost — retrieval, reverse projection, uncertainty propagation, descriptor lookup, selection, detailed scoring, logging (plus buffer maintenance and no-declaration episodes) — against **cached full history (B7)** and **continuous multi-hypothesis AMCL (B4)** (incl. startup, per-episode processing, marginal query cost; charge AMCL to TRACE if used for retrieval), and against uncached ray casting. Report mean paired CPU time/episode, p95 wall latency after declaration, cache build cost/map, peak memory, cold and warm runs on identical hardware. Suggested tolerable recall loss vs B7: 5 percentage points (for discussion before test sizing). A smaller K alone does not establish savings.

## 4. Frozen comparators
| ID | Comparator | Purpose |
|---|---|---|
| B0 | Original GNM arrival declaration | Reference |
| B1 | Development-tuned arrival threshold | Simple fix? |
| B2 | Temporal persistence | Simple fix? |
| B3 | Endpoint-only (current) LiDAR scan match | Value of any history |
| B4 | Continuous AMCL retaining distinct pose clusters | Does continuous localisation already solve it? |
| B5 | Uniform historical K | Is the selector useful? (decisive, same K) |
| B6 | Seeded random historical K | Is the selector useful? (same K) |
| B7 | All eligible history, cached | Quality + runtime reference |
| B8 | Claxton et al. 2024 (best verified visual match + forward odometry); called "Claxton-inspired adaptation" unless faithfully reproduced | Primary published competitor |
| TRACE | Discriminative historical selection | Proposed |
B3–B8 share candidates, scoring, eligible history and K where inputs permit, on identical frozen declaration streams.

Hypotheses: H1 higher wrong-declaration recall than B5 at the same K, thresholds set on development data targeting 5% false challenges among correct declarations; unknown on a wrong declaration counts as a miss; report coverage and false support. H2 as §3. H3 symmetric approaches: report unknown / erroneous support / erroneous challenge. H4 drift robustness (secondary). Shadow mode only; no recovery or physical-safety claims.

## 5. Experiment E0 — GNM closed-loop baseline failure screen
- Isaac Sim + ROS 2, frozen GNM checkpoint, closed loop; ground truth withheld from navigation and monitor.
- 6 layout families × 2 visual conditions (clean, ambiguous) × 4 matched starts = **48 assigned episodes**.
- Pin checkpoint, goal image, decision wrapper, distance threshold, timestamps, environment, seeds, requested goal pose, scoring radius. If no discrete declaration exists, define and name the wrapper before data collection; never infer STOP from final pose.
- Per-episode outcome: correct declaration / wrong declaration / timeout / collision / protective stop / missing telemetry / execution failure. Unit = first genuine declaration per episode. Report wrong/assigned and wrong/scorable.
- **Feasibility gate (deadline 20 Dec 2026):** 48/48 accounted for; **≥8 wrong declarations across ≥3 layout families**; **≥8 correct declarations**; **0 ground-truth leakage**. Resource thresholds, not a power calculation. Feasibility runs are never reused as held-out test.
- If sparse: preserve the result; restrict to controlled, disclosed, scripted candidate challenges; never pool with natural GNM declarations or claim a deployment error rate. If geometry cannot distinguish scripted positive controls, stop the method claim.

## 6. Schedule
| Deadline | Deliverable |
|---|---|
| 20 Dec 2026 | E0 feasibility decision + two-corridor positive/negative controls |
| 27 Dec 2026 | Cache timings, candidate coverage, B3–B7, B8 feasibility |
| 3 Jan 2027 | Drift ablation, development calibration, test size, protocol freeze |
| 10 Jan 2027 | Held-out execution, locked ledger |
| 17 Jan 2027 | Paired tables, audit, clean rerun |
| 24 Jan 2027 | Manuscript decision |
| 7 Feb 2027 | Absolute limit for corrections / submission decision |

## 7. Minimum per-run record
Assignment ID, layout family, start, goal, condition, seed, checkpoint + code hashes, map version, sensor timestamps, odometry + uncertainty, raw decision + timestamp, termination cause, candidate IDs, selected indices, residuals, verdict, stage timings, failure reason. Blinded reference pose joined after inference by run ID; independent scoring script recomputes tables (VEAP preserves records).
