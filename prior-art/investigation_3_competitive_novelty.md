# Investigation 3 — Competitive prior art and algorithmic novelty (TRACE)

Written 13 Dec 2026 (Europe/London, GMT). Workspace: /workspace/research/trace-paper-01
Builds on: prior-art/investigation_1_trace_novelty.md, protocols/investigation_2_amendment.md (locked 5-step TRACE, B0–B8, E0).
Provenance: audit run directly (no Feynman run; Feynman's OpenRouter key still returns 401 per outputs/FEYNMAN_RUN_STATUS.md). Public papers and code only. Full texts saved under literature/inv3/ (PDF + pdftotext). Every DOI/arXiv ID below re-resolved via Crossref / arXiv API on 13 Dec 2026 → evidence/citation_verification.json (section investigation_3).

## 0. Reading ledger (strict)

FT = full text fetched and the method/core sections actually inspected (targeted reading, not every page). AB = abstract (or abstract + figure caption) only. META = bibliographic metadata only (used for a classical result, not as evidence about content).

**FT: 14 total** (3 from Investigation 1 + 11 new). **AB: 9. META: 7.** Week-1 target of ≥10 FT is met.

| # | Paper | Verified ID | Read | Role |
|---|---|---|---|---|
| 1 | Claxton et al., RA-L 9(12) 2024 | 10.1109/LRA.2024.3483045 · arXiv 2407.08162 · code QVPR/aarapsiproject (HTTP 200) | FT | Task competitor (B8) |
| 2 | Zhang et al., *Move First, Commit Later*, arXiv 2026 (preprint) | arXiv 2607.17103v2 | FT | Mechanism competitor |
| 3 | Shelly & Indelman, RA-L 7(2) 2022 | 10.1109/LRA.2022.3143298 | FT | Retrospective disambiguation |
| 4 | Carlone & Karaman, T-RO 35(1) 2019 | 10.1109/TRO.2018.2872402 · arXiv 1610.03344 | FT | Budgeted greedy selection (logdet / λ_min) |
| 5 | Antonante, Nilsen & Carlone, AIJ 325 2023 | 10.1016/j.artint.2023.103998 · arXiv 2205.10906 · code MIT-SPARK/PerceptionMonitoring (HTTP 200) | FT | Label-free runtime monitoring, diagnosability |
| 6 | Carson, Ford & Milford, RA-L 7(4) 2022 | 10.1109/LRA.2022.3191205 · code QVPR/predict2improve (HTTP 200) | FT | Supervised (SVM) VPR integrity prediction |
| 7 | Akai et al., RA-L 4(4) 2019 | 10.1109/LRA.2019.2929999 | FT | LiDAR aligned/misaligned/unknown failure detection |
| 8 | Jensfelt & Kristensen, IEEE TRA 17(5) 2001 | 10.1109/70.964673 | FT | Multiple-hypothesis pose tracking |
| 9 | Fox, Burgard & Thrun, RAS 25(3–4) 1998 | 10.1016/S0921-8890(98)00049-9 | FT | Active localisation by expected-entropy minimisation |
| 10 | Tian, Khosoussi & How, IJRR 2021 (online 2020) | 10.1177/0278364920948594 · arXiv 1907.04904 | FT | Budgeted submodular selection of candidates for geometric verification |
| 11 | Krause, McMahan, Guestrin & Gupta, JMLR 9 2008 | JMLR 9(93):2761–2801 (no DOI; jmlr.org verified) | FT | **Max-min (robust) observation selection: hardness + SATURATE** |
| 12 | Yu et al., ROVER, IEEE T-ASE 23 2026 | 10.1109/TASE.2026.3684100 · arXiv 2508.13488 | FT | **New finding:** trajectory-prior verification of a proposed match in repetitive environments |
| 13 | Naghshvar & Javidi, Ann. Stat. 41(6) 2013 | 10.1214/13-AOS1144 · arXiv 1203.4626 | FT | Active (Chernoff) hypothesis testing |
| 14 | García et al., PMH-MCL, ICRA 2023 | 10.1109/ICRA48891.2023.10160957 · arXiv 2209.07586 · code fmrico/mh_amcl (HTTP 200) | FT | Multi-population MCL in ROS 2/Nav2 → concrete B4 |
| – | Arana et al. ICRA 2019 (10.1109/ICRA.2019.8794115); Hafez et al. RA-L 2020 (10.1109/LRA.2020.2975769); Joerger & Pervan TAES 2019 (10.1109/TAES.2018.2850381) | verified | AB | NSF-PAR PDF fetch failed from the box (curl error 35) and via web fetch (504). Not upgraded. |
| – | SeqSLAM, Milford & Wyeth ICRA 2012 (10.1109/ICRA.2012.6224623) | verified | AB | QUT ePrints returned 403; mirror returned HTML |
| – | Reliable-loc, ISPRS J. 224 2025 (10.1016/j.isprsjprs.2025.03.029 · arXiv 2411.07815) | verified | AB | Sequential LiDAR MCL + status monitoring |
| – | StopWatch, arXiv 2610.23841 (2026); CLOSER arXiv 2610.28476 (2026); Akai TITS 2022 (10.1109/TITS.2022.3164397); GNM ICRA 2023 (10.1109/ICRA48891.2023.10161227) | verified | AB | Stop/goal verification in ObjectNav; GNM mechanism |
| – | ESVNav, RA-L 2026 (10.1109/LRA.2026.3760726); Chernoff 1959 (10.1214/aoms/1177706205); Huber 1965 (10.1214/aoms/1177699803); Nemhauser, Wolsey & Fisher 1978 (10.1007/BF01588971); Kailath 1967 (10.1109/TCOM.1967.1089532); Das & Kempe arXiv 1102.3975; Song et al. arXiv 2309.16164 | verified | META | Classical results cited for maths only; ESVNav content NOT read (should be read next: an RA-L 2026 "stop verification" paper is a direct framing threat) |

Search limits: Crossref, arXiv API, web search. Not searched: IEEE Xplore full-text search, Google Scholar, Scopus. A miss in those cannot be excluded.

---

## Q1. Who has already implemented our proposed mechanism?

**Blunt answer: nobody, as far as this search reaches — but every one of the five ingredients is published, and the selection rule in Step 4 is a retrospective, budgeted instance of Chernoff's (1959) rule. The mechanism is new as a combination, not as a principle.**

| TRACE ingredient | Already published by | Status |
|---|---|---|
| (1) Offline pose-indexed predicted-range cache | Standard (likelihood fields / precomputed ray casting in MCL); Scan Context-style descriptors (Kim & Kim 2018) | Engineering, not novelty |
| (2) Map-only rival pose retrieval | Multi-hypothesis generation from map + scan: Jensfelt & Kristensen 2001 (FT), PMH-MCL 2023 (FT, multi-scale matching seeds new populations), Zhang 2026 (FT, proposal voting) | Established |
| (3) Reverse SE(2) reconstruction from candidate endpoint + odometry | Claxton 2024 propagates **forward** from best verified past match (FT); Zhang 2026 checks scans along the LIO trajectory under each alignment (FT); ROVER 2026 scores trajectory consistency per candidate loop (FT) | Backward-from-competing-endpoints variant not found; small step from prior art |
| (4) Budgeted Top-K discriminative selection | Carlone & Karaman 2019 (FT, greedy over logdet/λ_min); Tian et al. 2021 (FT, budgeted selection of verifications); Krause et al. 2008 (FT, max-min objectives); Chernoff 1959 / Naghshvar & Javidi 2013 (FT, choose the observation most discriminative against the closest alternative) | **Principle established; retrospective application to arrival verification not found** |
| (5) Robust margin test + abstention | Zhang 2026 COMMIT/DEFER/AMBIGUOUS (FT); Akai 2019 aligned/misaligned/unknown (FT); integrity-risk alerts (Arana/Hafez, AB); Huber 1965 robust probability-ratio test (META) | Established |
| Target: a learned policy's arrival declaration | Claxton 2024 (VPR goal-zone, FT); StopWatch/CLOSER/ESVNav (ObjectNav/VLN stop verification, semantic, AB/META) | Partially occupied by semantic stop verifiers; geometric map-based audit of GNM-style arrival not found |

No paper or repo found combines (1)+(3)+(4)+(5) for an arrival decision. Closest whole-pipeline overlaps: **Zhang 2026** (2,3,5 with LiDAR; no budgeted selection; goal = global initialisation) and **ROVER 2026** (verify a proposed "you are here" match using trajectory history in repetitive environments; loop closures, not arrivals; accept/reject; trajectory-only score, no map-predicted observations). ROVER was not in Investigation 1 and must be cited.

## Q2. Which published algorithm is our strongest direct competitor?

**#1 direct algorithmic competitor: Zhang et al. 2026 (*Move First, Commit Later*).** It is the only paper found that verifies proposals by checking LiDAR along the odometry trajectory against a map under competing explanations and outputs a three-way verdict, in repetitive indoor layouts. TRACE without Step 4 *is* essentially a Zhang-style verifier applied to arrival. Caveat: it is an un-refereed preprint with no code found, so it cannot be the formal baseline.

**#1 baseline/reviewer competitor stays Claxton et al. 2024 (B8)** — peer-reviewed, same task framing (verify navigation localisation toward a goal, label-free at runtime, odometry + history), real robot, public code.

Practical consequence: **frame B7 explicitly as a "Zhang-style full-history competing-explanation verifier"** (same rivals, same scoring, all eligible scans). No new baseline is needed and the frozen B0–B8 set holds.

| | Claxton 2024 (FT) | Zhang 2026 (FT) | Shelly & Indelman 2022 (FT) | Carlone & Karaman 2019 (FT) | Arana/Hafez/Joerger 2019–20 (AB) |
|---|---|---|---|---|---|
| Exact math | Learned integrity classifier on VPR similarity-vector statistics; history-of-queries picks the best verified match, then forward odometry | Proposal generation (STSL triangle descriptors, Pose-Hough voting), occupancy-aware scorer reused on later submaps, cumulative route refutation | Bayesian belief over data-association hypotheses, retrospectively re-weighted by later evidence, incremental reuse | Anticipatory greedy feature selection maximising logdet or λ_min of horizon information matrix; λ_min shown to be non-submodular but approximately so | Integrity risk under fault/mis-association hypotheses over a fixed-lag window (abstract level) |
| Sensors | Camera + odometry, reference route | 3D LiDAR + LIO + BIM | Generic (simulated aliased environment) | Camera + IMU | LiDAR features + landmark map |
| Runtime cost | Real-time on robot (claimed) | Not extracted in my read | Complexity reduction claimed | Lazy greedy; back-end time reduced | Recursive (abstract) |
| Abstention | Reject / "not sure" | COMMIT / DEFER / AMBIGUOUS (geometric support, not calibrated probability) | Multimodal belief retained | None | Alert when integrity risk exceeds bound |
| Public code | Yes (QVPR/aarapsiproject) | None found | None found | Not checked | Not checked |
| What TRACE adds | Map-predicted LiDAR, competing endpoints, budget | Budgeted discriminative selection; arrival target; calibrated thresholds | Map-predicted LiDAR, budget, arrival | Discrimination objective (vs estimation objective), verification | Learned-policy arrival, selection |

## Q3. What specific mathematical contribution can we make?

### 3.1 Weaknesses in the locked Step 4–5 maths

1. **Max-min greedy has no guarantee and can fail arbitrarily badly.** F_min(S) = min_r Σ_{i∈S} s_{ir} is not submodular. Krause et al. 2008 (FT) give a greedy counterexample with ratio → 0 and prove (Thm 3) that, unless P=NP, no polynomial algorithm approximates max_{|S|≤k} min_i F_i(S) for general submodular F_i without relaxing k. SATURATE (Thm 5) only gives a bicriterion guarantee (optimal worst-case score with a set larger by a log factor α). TRACE's tie-breaking heuristics do not fix this. (With modular s_ir and small N, R, the exact max-min is a tiny MILP; this is a valid oracle for measuring greedy's gap but must be charged in H2.)
2. **Additive scores double-count correlated scans.** Consecutive 2D scans see the same walls, and every reconstructed pose x_i(g) = g·O_t⁻¹·O_i shares the error of the endpoint g and of O_t. Treating Σ_i s_{ir} as independent evidence inflates separation and drives the selector toward clusters of near-duplicate scans. The "separated indices" rule is an ad-hoc patch for this.
3. **Per-scan "squared separation / variance" ignores the cross-covariance from shared pose uncertainty.** The correct quantity for a set is a quadratic form in the joint covariance, not a sum.
4. **Robust loss on residuals can mask contradicting evidence.** Huber/Cauchy weights shrink exactly the scans with large residuals under g, which are the scans that refute g. Applied separately to each hypothesis's residuals, this breaks the likelihood-ratio structure and can make every hypothesis look acceptable (silent false support).
5. **Neyman–Pearson ceiling.** Under a correct model, the full-history LRT (B7) is at least as powerful as any subset. TRACE can beat B7 on detection only under misspecification (drift, dynamic obstacles, map error), never in principle. H1 is correctly targeted at B5, not B7.
6. **Calibration.** Margin thresholds set on development layouts have no finite-sample guarantee under layout shift. Thresholds must be split by layout family and their realised test rates reported (already in the protocol).

### 3.2 Proposed formulation (cleanest publishable version)

Hypotheses h ∈ {g} ∪ R (R = map-retrieved rivals). Reconstructed pose x_i(h) = h ⊕ (O_t⁻¹ O_i). Cached predicted descriptor d̂_i(h) = D(x_i(h)). Observed descriptor y_i.
Per-scan covariance: Σ_i(h) = Σ_desc + J_i(h) P_{i|t} J_i(h)ᵀ + σ_0² I, where P_{i|t} is the odometry covariance propagated backward from t to i and J_i is the descriptor Jacobian with respect to pose (finite difference on the cache).

**Pairwise discriminability (Gaussian, pooled covariance):**
δ_i(g,r) = (d̂_i(g) − d̂_i(r))ᵀ Σ̄_i⁻¹ (d̂_i(g) − d̂_i(r)),  Σ̄_i = ½(Σ_i(g) + Σ_i(r)).
For equal covariances the Bhattacharyya distance is δ/8 (Kailath 1967 is the signal-selection precedent). Under conditional independence the pairwise Bayes error over S is bounded by √(π_g π_r)·exp(−Σ_{i∈S} δ_i(g,r)/8).

**Selection objective (replaces max-min):**
F(S) = Σ_{r∈R} w_r [1 − exp(−β Σ_{i∈S} δ_i(g,r))],  β = 1/8, w_r ∝ √(π_g π_r).
- Maximising F minimises the union Bhattacharyya bound on misdecision, Σ_r w_r exp(−β Δ_r(S)).
- F is a non-negative sum of concave functions of modular functions, so it is **monotone submodular**. Greedy therefore achieves ≥ (1 − 1/e)·OPT (Nemhauser, Wolsey & Fisher 1978). This is the provable guarantee max-min cannot have (Krause 2008).
- As β grows, F concentrates on the least-separated rival, recovering max-min behaviour as a soft-min. β can be swept as an ablation.

**Correlation handling (two options, pre-register one):**
(a) Partition the eligible history into blocks (overlap/time) and allow at most one scan per block: a partition matroid. Greedy on monotone submodular over a matroid keeps a ½ guarantee (Fisher–Nemhauser–Wolsey 1978 part II; not verified here, so cite only after checking).
(b) Use the joint quadratic form Δ_r(S) = m_{r,S}ᵀ Σ_S⁻¹ m_{r,S}, where Σ_S includes the shared endpoint/drift term. Greedy is then only "weakly submodular" (Das & Kempe 2011 submodularity ratio; META). Report the empirical gap against exhaustive search on small cases instead of claiming a bound.

**Decision rule (robust LLR, not robust residuals):**
λ_i(r) = clip_c( ½[e_i(r)ᵀΣ_i(r)⁻¹e_i(r) − e_i(g)ᵀΣ_i(g)⁻¹e_i(g)] + ½ log(|Σ_i(r)|/|Σ_i(g)|) ),  Λ_r(S) = Σ_{i∈S} λ_i(r).
Clipping the per-scan log-likelihood ratio is Huber's (1965) minimax-robust probability-ratio test structure. It bounds any single scan's influence symmetrically, without silencing evidence against g.
- **Supported:** g passes an absolute fit test (robust NIS ≤ γ_fit) and min_r Λ_r(S) ≥ τ_S.
- **Challenged:** some r* passes the fit test and −Λ_{r*}(S) ≥ τ_C.
- **Abstain:** otherwise, or when the fraction of clipped scans is > ρ_max, or when every candidate fails the fit test (all-candidates-wrong case).
- τ_S, τ_C, γ_fit, ρ_max are set on development layouts at 5% false challenge on correct declarations. Squared (unclipped) LLR is the ablation.

**What is actually publishable:** "Budgeted retrospective active hypothesis testing for arrival verification: a submodular union-Bhattacharyya selection objective with a (1−1/e) greedy guarantee and a Huber-clipped LLR three-way decision." Each part is classical (Chernoff, Kailath, Nemhauser, Huber, Krause). The contribution is the formulation, the guarantee transfer to retrospective map-predicted LiDAR, and the empirical cost/accuracy curve. That is honest, clean and incremental. **Recommend amending Step 4 from max-min greedy to F(S) before the 3 Jan protocol freeze** (this changes the locked Investigation 2 algorithm, so Frank must decide).

## Q4. Can a simpler existing method achieve the same result?

**Often yes. TRACE wins only in a predictable, narrow regime, and that regime must be stated in the paper.**

| Baseline | Matches or beats TRACE when | TRACE wins when |
|---|---|---|
| **B7 cached full history** (= Zhang-style verifier) | The model is well specified (Neyman–Pearson), **or** detailed per-scan scoring is cheap. With 2D LiDAR plus a likelihood field or cache, scoring N≈100 scans × R≈5 rivals may take only milliseconds, which would kill H2. | Detailed scoring is expensive (per-scan registration/ICP refinement under each hypothesis, or high-beam 3D scans), **or** many low-information scans carry small correlated biases (drift, dynamic obstacles, map error) that accumulate in B7. B7 must use the same LLR clipping, so this advantage must be shown, not assumed. |
| **B5 uniform-K** | Discriminative evidence is spread along the history, or K·L/N ≥ 1, where L = length (in scans) of the discriminative segment and N = eligible history. A uniform stride N/K hits a contiguous segment of L scans with probability min(1, K·L/N) over a random phase. | Evidence is concentrated (e.g. a side opening visible for a few scans) and K·L/N ≪ 1. Example arithmetic, not data: N=100, K=5, L=5 → uniform hit probability 0.25. **Report L/N per layout. Reviewers will say the layouts were designed for this, so natural layouts must be included.** |
| **B4 continuous MH-AMCL** (PMH-MCL / mh_amcl is a ready ROS 2 implementation) | It is already running for other reasons (marginal cost ≈ 0) and keeps the correct cluster alive. With enough particles and no premature pruning, it integrates all evidence. | No localiser runs (GNM is map-free at policy level), so TRACE's event-triggered cost competes with continuous 10 Hz filtering. **Or** AMCL has collapsed onto the wrong mode (particle depletion in symmetric corridors). **Or** a calibrated three-way verdict is required. If TRACE uses AMCL for rival retrieval, that cost is charged to TRACE. |
| **B8 Claxton** | Visual VPR on a pre-recorded reference route is reliable, and the route is fixed. | The failure is visual aliasing (identical doors), because Claxton verifies in the same visual modality. A map plus LiDAR is available, but no reference traversal or trained integrity model. B8 needs a route and calibration data that TRACE does not, which must be reported. |

**Day-1 microbenchmark (do before 27 Dec):** time per (scan × hypothesis) for detailed scoring and the full B7 latency on the RTX 4080 machine. If B7's p95 latency is ≲ 10 ms, H2 as a compute claim is dead. Reframing it as a robustness claim would be a new hypothesis and must be pre-registered before the freeze, not after seeing results.

## Q5. Can we demonstrate a measurable improvement within eight weeks?

**Verdict: conditionally yes for a narrow claim (H1: TRACE > B5 at equal K, plus an honest cost curve against B4/B7). Unlikely for H2 (compute savings against B7) in 2D LiDAR.**

- **#1 go/no-go risk: E0 natural error population (gate on 20 Dec).** GNM does not emit a native STOP. It predicts temporal distance to the goal, and arrival comes from a graph/threshold wrapper (from the GNM abstract and search excerpt; not read in full). Wrong declarations are therefore partly a property of *our* wrapper threshold. The wrapper must be fixed and named before E0. With 7 days left (today is Sun 13 Dec), and no Isaac Sim / ROS 2 E0 artefacts yet in this workspace, building 6 layout families × 2 conditions × 4 starts and achieving ≥8 wrong declarations across ≥3 families plus ≥8 correct is tight. If it fails, fall back to the pre-declared scripted-controls study (no deployment error-rate claims).
- **#2 risk: H2 collapse** (Q4 microbenchmark, 27 Dec).
- **#3 risk: the reviewer says "designed layouts".** Mitigate by reporting L/N and including natural layouts.
- **Timeline fit:** 24 Jan manuscript is feasible only if E0 passes on 20 Dec and the Step 4 objective change (Q3) is decided by the 3 Jan freeze. 7 Feb is the hard stop. No slack exists for a failed E0 *and* a failed H2.

## Actions before the 3 Jan freeze
1. Read ESVNav (RA-L 2026, 10.1109/LRA.2026.3760726) and StopWatch in full: they are peer-reviewed / recent "stop verification" framing threats.
2. Retry the NSF-PAR PDFs for Arana 2019 and Hafez 2020 from another machine (box TLS failure) to upgrade AB → FT.
3. Decision for Frank: replace max-min greedy with F(S) (submodular union-Bhattacharyya), and replace residual robust loss with clipped LLR.
4. Relabel B7 as "Zhang-style full-history competing-explanation verifier". Implement B4 with fmrico/mh_amcl or Nav2 AMCL with cluster retention.
5. Add ROVER (T-ASE 2026) and Krause 2008 to related work.
