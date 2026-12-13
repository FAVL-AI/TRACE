# Investigation 1 — Adversarial prior-art audit of TRACE's novelty

Written 13 Dec 2026 at 16:20 (Europe/London, GMT). Workspace: /workspace/research/trace-paper-01
Pinned brief: protocols/trace_brief.md · Prompt: protocols/investigation_1_prompt.txt

## 0. Provenance and transparency (read first)

| Item | Status |
|---|---|
| Feynman 0.5.83 run (/deepresearch, headless --prompt) | **FAILED** at the first model call: '401: {"message":"User not found.","code":401}' from OpenRouter (model openrouter/openai/gpt-6.1-terra). A trivial "Reply OK" prompt failed the same way at 16:15 GMT, so the stored OpenRouter key has been rejected or revoked. Feynman produced **no research content**. |
| Feynman artefacts kept | outputs/feynman_inv1_run.log (the error), outputs/feynman-sessions/2026-12-13T16-12-53-430Z_*.jsonl (session record, holds only the prompt and the error), empty outputs/.plans and outputs/.drafts |
| Other Feynman gaps | No web-search provider configured ('feynman search status' shows "not configured", no saved keys). alphaXiv isn't signed in. pandoc is missing. |
| What this report actually is | An audit I ran directly, outside Feynman, with the Crossref REST API (every DOI was resolved through /works/<doi>), the arXiv export API, web search, and full-text reads of 3 papers. OpenAlex returned HTTP 429 (anonymous rate limit) and wasn't used. |
| Screening depth | About 45 records screened; 3 read in full text (the core sections, not every page); the rest assessed from abstract and metadata only. This falls short of the week-1 target of ≥10 full-text reads. |

Full-text (FT) vs abstract-only (AB) status appears for every method below. Where I write that a capability is "not reported", I mean I didn't see it in the material I read. It doesn't mean the method lacks it.

## 1. Novelty verdict (blunt)

**TRACE as currently framed is mostly assembled from established parts. Its components are each well covered. The whole is not literally published, as far as this search found, but two recent papers come uncomfortably close, and the computational-efficiency claim (H2) has a structural flaw.**

- **Already established:** multi-hypothesis localisation and its disambiguation over trajectory history (Jensfelt & Kristensen 2001; Duckett & Nehmzow 2001; Hsiao et al. 2020); retrospective re-weighting of competing hypotheses with later evidence (Shelly & Indelman 2022); LiDAR or laser localisation integrity monitoring over a window of past measurements, without ground truth, with alerts (Arana et al. 2019; Hafez et al. 2020; Joerger & Pervan 2019); scan-to-map localisation-failure detection (Akai et al. 2019/2022); budgeted, information-driven measurement selection (Carlone & Karaman 2019; Tian et al. 2021; Fox et al. 1998 prospectively).
- **Sharpest overlap 1: Claxton et al., RA-L 2024 (FT).** An integrity monitor verifies place-recognition position estimates during navigation **to a goal zone**, with no runtime labels. A second method takes the best verified match **from the recent trajectory and uses odometry to extrapolate** the current position. Code is public. This occupies "verify a navigation arrival or position decision retrospectively, label-free". Differences: it uses vision rather than LiDAR, a learned MLP rather than explicit hypothesis testing, binary accept or reject rather than three states, and no budgeted discriminative selection.
- **Sharpest overlap 2: Zhang et al., arXiv 2607.17103, 2026 (FT, preprint, not peer-reviewed).** In repetitive interiors it checks LiDAR scans on the **odometry trajectory** against a building model under **competing alignment hypotheses**, uses **cumulative route checks** to refute explanations, and outputs **COMMIT / DEFER / AMBIGUOUS**. This is almost exactly TRACE's hypothesis-testing and abstention core (criteria 1, 2, 3, 7 and 8). It differs in purpose (global initialisation rather than auditing a learned agent's arrival claim), in using submap voting with no Top-K discriminative selection, and in having no budget analysis.
- **Structural objection to H2 (compute):** I_i needs predicted scans ẑ_i(g) for *every* i and *every* hypothesis. That ray-casting is the dominant cost, and once it's done, evaluating E(g) on all W scans is almost free. As specified, Top-K therefore saves almost nothing against B7. By Neyman–Pearson, discarding scans can't make a correctly specified likelihood-ratio test more powerful, so Top-K can at best match B7 on detection. The compute claim survives only if (a) discriminability is **precomputed offline from the map** (for example a per-pose "discriminability field" for each pair of confusable goals), or (b) the expensive step is per-scan **pose-refined registration** (ICP or correlative matching under each hypothesis), with cheap predicted-scan differences used to choose which scans to register.

**The narrower claim that may survive (to be tested, not assumed):**
> A label-free, **post-hoc audit of a learned visual navigation agent's arrival declaration**: on declaration, the agent's recent LiDAR and odometry history is re-scored under the declared goal versus a **map-derived set of confusable goals**, using a budget of K scans chosen by **map-precomputed hypothesis-pair discriminability**, returning Supported, Challenged or Abstain with a calibrated error rate. It's evaluated against continuous multi-hypothesis localisation (B4), full-history testing (B7), uniform and random budgets (B5 and B6), and a Claxton-style integrity monitor.

The contribution then rests on (i) the setting: auditing learned-policy termination, which none of the localisation-integrity papers address; (ii) map-precomputed discriminative selection under a budget; and (iii) calibrated three-way decisions with a measured false-alarm rate. It's an incremental systems-and-evaluation contribution, not a new estimation principle. Rated **INCREMENTAL (defensible if B4 and B7 are beaten on cost or coverage), and UNRESOLVED until the full-text check is done.**

## 2. The ten closest competing methods (all DOIs or arXiv IDs resolved by API on 13 Dec 2026)

| # | Method (verified citation) | Venue / year | DOI / ID | Read | Exact overlap with TRACE | What it does not report (per material read) |
|---|---|---|---|---|---|---|
| 1 | O. Claxton, C. Malone, H. Carson, J. J. Ford, G. Bolton, I. Shames, M. Milford. *Improving Visual Place Recognition Based Robot Navigation by Verifying Localization Estimates* | IEEE RA-L 9(12):11098–11105, 2024 | 10.1109/LRA.2024.3483045 · arXiv 2407.08162 · code github.com/QVPR/aarapsiproject | FT (arXiv v2) | Label-free integrity monitoring of position estimates used for **goal-zone arrival**; retrospective "history-of-queries" check with **odometry extrapolation**; real-robot experiments (goal error ≈9.8→3.1 m, completion ≈41→55%) | LiDAR; explicit competing-hypothesis test; budgeted selection; three-way abstain output |
| 2 | Y. Zhang, Y. Guo, Z. Fan, J. Liu, X. Jia, G. Yang. *Move First, Commit Later: Selective LiDAR-to-BIM Global Initialization by Verifying Proposals Against Competing Explanations* | arXiv preprint 2607.17103v2, 2026 (**not peer-reviewed**) | arXiv:2607.17103 | FT (arXiv HTML) | LiDAR plus odometry trajectory checked against a map under **competing hypotheses**; cumulative route refutation; **COMMIT/DEFER/AMBIGUOUS** abstention in repetitive interiors; real and simulated | Learned-agent arrival audit; Top-K discriminative budget (no code link found) |
| 3 | O. Shelly, V. Indelman. *Hypotheses Disambiguation in Retrospective* | IEEE RA-L 7(2):2321–2328, 2022 | 10.1109/LRA.2022.3143298 | FT (author PDF) | **Retrospective** re-weighting of competing (data-association) hypotheses with accumulated evidence; disambiguates even when the current belief stays multimodal; incremental reuse to cut compute | Simulation only (aliased environment); no arrival or termination setting; no observation subset selection; no public code found |
| 4 | H. Carson, J. J. Ford, M. Milford. *Predicting to Improve: Integrity Measures for Assessing Visual Localization Performance* | IEEE RA-L 7(4):9627–9634, 2022 | 10.1109/LRA.2022.3191205 | AB | Label-free prediction of whether a localisation estimate is in or out of tolerance (integrity) | LiDAR; hypotheses; budget |
| 5 | G. D. Arana, O. A. Hafez, M. Joerger, M. Spenko. *Recursive Integrity Monitoring for Mobile Robot Localization Safety* (+ Hafez et al., *…Integrity Monitoring Method for Fixed-Lag Smoothing*, RA-L 5(2), 2020, 10.1109/LRA.2020.2975769) | ICRA 2019, pp. 305–311 | 10.1109/ICRA.2019.8794115 | AB | Integrity risk for **LiDAR feature** localisation over a **window of past measurements** (fixed-lag), including mis-association hypotheses; alerts without ground truth | Learned-policy arrival; per-scan selection |
| 6 | M. Joerger, B. Pervan. *Quantifying Safety of Laser-Based Navigation* | IEEE TAES 55(1):273–288, 2019 | 10.1109/TAES.2018.2850381 | AB | RAIM-style integrity transferred to laser navigation, covering incorrect-association hypotheses: Bo's "strategy from another domain", already done for LiDAR | Arrival verification; budget |
| 7 | N. Akai, L. Y. Morales, T. Hirayama, H. Murase. *Misalignment Recognition Using MRFs With Fully Connected Latent Variables for Detecting Localization Failures* (+ TITS 23(10), 2022, 10.1109/TITS.2022.3164397) | IEEE RA-L 4(4):3955–3962, 2019 | 10.1109/LRA.2019.2929999 | AB | Label-free **LiDAR scan-to-map** consistency to detect localisation failure online | Competing goals; retrospective selection |
| 8 | P. Jensfelt, S. Kristensen. *Active Global Localization for a Mobile Robot Using Multiple Hypothesis Tracking* (+ Fox, Burgard, Thrun, *Active Markov Localization*, RAS 25(3–4), 1998, 10.1016/S0921-8890(98)00049-9) | IEEE TRA 17(5):748–760, 2001 | 10.1109/70.964673 | AB | Explicit competing-pose hypotheses resolved by odometry plus range evidence; **information-driven choice of observations** (prospective, by acting, not retrospective) | Retrospective budgeted selection; learned agent |
| 9 | L. Carlone, S. Karaman. *Attention and Anticipation in Fast Visual-Inertial Navigation* | IEEE T-RO 35(1):1–20, 2019 | 10.1109/TRO.2018.2872402 | AB | **Budgeted Top-K measurement selection** by information value (log-det, submodular greedy). This is the mathematical precedent for S_K | Hypothesis discrimination; verification |
| 10 | P. Antonante, H. G. Nilsen, L. Carlone. *Monitoring of Perception Systems: Deterministic, Probabilistic, and Learning-Based Fault Detection and Identification* | Artificial Intelligence 325:103998, 2023 | 10.1016/j.artint.2023.103998 | AB | Label-free runtime **perception monitoring** via cross-module and temporal consistency, with formal limits of diagnosability | Navigation arrival; map-predicted LiDAR |

Also checked and verified, not in the top 10: Parkinson & Axelrad 1988, *Navigation* 35(2):255–274, 10.1002/j.2161-4296.1988.tb00955.x (RAIM ancestor); Milford & Wyeth, SeqSLAM, ICRA 2012, 10.1109/ICRA.2012.6224623; Tian, Khosoussi & How, IJRR 40(10–11), 2021, 10.1177/0278364920948594 (budgeted loop-closure verification); Hsiao et al., ARAS, IROS 2020, 10.1109/IROS45743.2020.9341384; Duckett & Nehmzow, RAS 2001, 10.1016/S0921-8890(00)00116-0; Kim & Kim, Scan Context, IROS 2018, 10.1109/IROS.2018.8593953; Lei et al., IEVE, CVPR 2024, 10.1109/CVPR52733.2024.01545 (image-goal verification). Recent arXiv preprints, metadata confirmed via the arXiv API: CLOSER 2610.28476 (target / non-target / uncertain stop verification for ObjectNav); InFeR 2510.24680 (label-free OOD failure detection for an imitation-learned visual navigation policy); AnyImageNav 2604.05351 (geometric stop verification); Zhang et al. 2511.01219 (DOI 10.1109/TIM.2026.3694741 as listed by arXiv; not independently resolved).

## 3. Evidence matrix across the 8 criteria
● = clearly performs (in the material read) · ◐ = partial or analogous · ○ = not reported · AB = abstract-only basis

| Method | 1 Hist. LiDAR verif. | 2 Retro. trajectory | 3 Competing hypotheses | 4 Informative selection | 5 Budgeted PR | 6 Wrong nav. arrival | 7 No runtime GT | 8 Abstain / uncertainty |
|---|---|---|---|---|---|---|---|---|
| Claxton 2024 (FT) | ○ (visual) | ● | ○ | ◐ (best verified match) | ○ | ◐ (goal-zone VPR) | ● | ◐ (reject) |
| Zhang 2026 preprint (FT) | ● | ● | ● | ○ | ○ | ○ | ● | ● |
| Shelly & Indelman 2022 (FT) | ◐ | ● | ● | ○ | ◐ (complexity cut) | ○ | ● | ◐ |
| Carson 2022 (AB) | ○ | ○ | ○ | ○ | ○ | ◐ | ● | ◐ |
| Arana / Hafez 2019–20 (AB) | ● | ● (fixed-lag) | ◐ (mis-association) | ○ | ○ | ○ | ● | ● (integrity risk) |
| Joerger & Pervan 2019 (AB) | ● | ◐ | ◐ | ○ | ○ | ○ | ● | ● |
| Akai 2019/22 (AB) | ● | ○ | ○ | ○ | ○ | ○ | ● | ◐ |
| Jensfelt 2001 / Fox 1998 (AB) | ● | ● | ● | ◐ (prospective) | ○ | ○ | ● | ◐ |
| Carlone & Karaman 2019 (AB) | ○ | ○ | ○ | ● | ● | ○ | ● | ○ |
| Antonante 2023 (AB) | ○ | ◐ (temporal) | ◐ (fault hypotheses) | ○ | ○ | ○ | ● | ◐ |
| **TRACE (proposed)** | ● | ● | ● | ● | ● | ● | ● | ● |

Reading: every column TRACE claims is already filled by at least one prior method. No single paper found fills all eight. Columns 4+6 together (discriminative retrospective selection *in service of* auditing a learned agent's arrival) are the only empty combination.

## 4. Research gap analysis
1. **Setting gap (strongest).** Localisation-integrity work (rows 4–7) certifies a *localiser's* pose. VPR integrity (rows 1 and 4) certifies a *place-recognition* match. None audits a **learned end-to-end navigation policy's termination decision** (GNM/ViNT), whose STOP isn't a pose estimate. This is the gap Bo's questions point at.
2. **Selection gap (conditional).** Budgeted selection exists for estimation (Carlone & Karaman) and loop-closure verification (Tian et al.), but not as retrospective selection by *hypothesis-pair discriminability* for verification. It counts only if it really saves compute (see the H2 flaw) or improves robustness.
3. **Calibrated abstention gap.** Zhang 2026 types its abstentions but says its scores "express geometric support rather than calibrated correctness probabilities". TRACE can contribute **calibrated** false-alarm control (for example conformal or sequential-test thresholds) and an explicit S6 indistinguishability test.
4. **Not a gap:** "use the journey to disambiguate", "multi-sensor consistency", "RAIM for robots", "historical LiDAR vs map". All of these are published.

## 5. Strongest reviewer objections (a SLAM / localisation reviewer such as Dr Bo Wei)
1. "This is multi-hypothesis localisation (or MH-iSAM2/ARAS) run lazily at STOP. Why not run AMCL/MHT continuously and check the goal?" → B4 must be strong (a well-tuned multi-hypothesis AMCL with access to the same map), and TRACE must show a win on cost, coverage or calibrated FAR. A tie isn't enough.
2. "Your compute saving is illusory: you ray-cast every scan under every hypothesis to compute I_i." → Precompute discriminability from the map, or select before expensive registration. Report total cost including selection.
3. "Shelly & Indelman 2022 already do retrospective hypothesis disambiguation, and Joerger/Arana/Hafez already do LiDAR integrity over fixed-lag windows." → Cite them up front and position TRACE as an application and selection layer, not a new inference principle.
4. "Claxton et al. 2024 already verify goal-zone arrival label-free with trajectory history and odometry, on a real robot." → Implement a Claxton-style monitor as an extra baseline (B8). Their code is public.
5. "Where do the confusable hypotheses G come from without ground truth?" → Must be derived from the map alone (for example goal-appearance or scan-signature aliasing search). An oracle G leaks ground truth.
6. "Odometry drift over window W breaks reconstruction." → S7 needs a drift sweep with W vs drift curves, and a check of whether a robust ρ suffices.
7. "Discarding data can't beat a full likelihood-ratio test (Neyman–Pearson)." → Claim efficiency or robustness, never better detection than B7.
8. "Does GNM actually make wrong-arrival errors in your scenes?" → Measure the B0 wrong-arrival rate first. If it's near zero the study has no positives. Scripted wrong arrivals must be labelled as such.
9. "S5/S6 are constructed to favour you." → Add natural (non-designed) confusable layouts and report S6 abstention honestly.

## 6. Reproducibility report
- **Code available:** Claxton 2024 (github.com/QVPR/aarapsiproject, stated in the paper). No code link was found for Shelly 2022 or Zhang 2026 in the text read. The others weren't checked at abstract level.
- **Reproducible baselines for us:** AMCL (ROS 2 nav2), Claxton monitor (public), full-history likelihood-ratio test (trivial given TRACE's ray-caster), uniform and random K.
- **This audit:** every DOI was re-resolved via the Crossref /works/<doi> endpoint (see evidence/citation_verification.json). arXiv metadata came from export.arxiv.org. Queries and run logs are in outputs/. No unverified citations remain in this report.

## 7. Recommended next actions (week 1)
1. Fix Feynman's model auth (needs Frank: re-enter or replace the OpenRouter key with 'feynman model login'), configure a search provider, then rerun this exact prompt as an independent second pass and diff it against this report.
2. Full-text read of rows 4–10 plus Duckett 2001 and Hsiao 2020 to reach ≥10 full-text reads.
3. Reframe TRACE around the surviving claim (section 1). Redefine I_i as map-precomputed. Add B8 (Claxton-style integrity monitor) and a strong multi-hypothesis AMCL to B4.
4. Then Investigation 2 (Dr Wei's rWiFiSLAM, 10.1109/LRA.2024.3390548, verified), focused on how its loop-closure validation and robust pose-graph handling of WiFi-ranging outliers maps onto TRACE's hypothesis test.
