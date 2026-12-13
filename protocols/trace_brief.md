# TRACE — Pinned Mechanism Brief (v1, 2026-12-13)

**TRACE** = Trajectory-Based Retrospective Arrival Consistency Evaluation (provisional name).
Status: *proposed* algorithm. No experimental results yet. Novelty unconfirmed (see prior-art/investigation_1_trace_novelty.md).

## Problem
A learned visual navigation agent (GNM, later ViNT) may declare arrival at the wrong destination when the current view is ambiguous or degraded (identical doors, faded markers, occlusion, similar corridors). Question: can the robot challenge that arrival declaration, **without runtime ground-truth labels**, by examining the journey it has just completed?

## Runtime inputs (no GT)
Registered 2-D occupancy map with registered goal pose(s); 2-D LiDAR history; relative odometry/IMU; uncertainty estimates. Simulator ground truth is held only by the experimental evaluator.

## Formulation
Historical buffer: H_t = {(z_i, ΔT_i, Σ_i)}_{i=t-W}^{t}  — LiDAR scan z_i, relative motion ΔT_i, uncertainty Σ_i, window W.

Competing hypotheses: G = {g_0, g_1, ..., g_m}; g_0 = declared destination, g_1..g_m = plausible alternative poses (e.g. visually similar endpoints).

For each g, back-propagate poses via ΔT and predict scans ẑ_i(g) by ray-casting the map.

1. Discriminative score (two-hypothesis form): I_i = ||ẑ_i(g_0) − ẑ_i(g_1)||² / (σ_i² + ε)
2. Budgeted selection: S_K = TopK_i(I_i)  (e.g. K=5 of 100; K is an experimental parameter)
3. Robust hypothesis cost: E(g) = Σ_{i∈S_K} ρ( ||z_i − ẑ_i(g)|| / (σ_i + ε) ),  ρ robust loss (Huber/Cauchy)
4. Decision margin: D = min_{g≠g_0} E(g) − E(g_0)
   - D > τ_s → **Supported**
   - D < −τ_c → **Challenged**
   - |D| small, or all E(g) above absolute fit threshold, or missing/stale evidence → **Abstain**
   Thresholds calibrated on development data only.

## Baselines
- B0 native GNM arrival declaration
- B1 tuned GNM arrival threshold
- B2 temporal confirmation
- B3 current-scan LiDAR matching
- B4 continuous map-based localisation (AMCL-style)
- B5 uniform historical selection (same K)
- B6 random historical selection (same K)
- B7 full-history comparison (all W)
Key comparison: TRACE vs B5/B6 at identical budget K; B7 for compute trade-off; B4 for "does it add anything beyond localisation".

## Scenarios
S1 distinct corridors · S2 identical doors · S3 faded marker · S4 occluded goal · S5 identical endpoints/different approaches (core) · S6 identical endpoints/identical approaches (must abstain) · S7 odometry drift · S8 missing LiDAR.

## Hypotheses
H1 detection > strongest matched-budget baseline at comparable FAR · H2 ≈ full-history detection with fewer observations (incl. selection cost) · H3 abstains when indistinguishable · H4 benefit survives degradation/moderate drift.

## Stack & deadline
Isaac Sim + ROS 2 Humble, GNM, shadow mode, VEAP evidence records; Yahboom M3 Pro optional validation.
Week 1 starts Mon 14 Dec 2026; target manuscript 24 Jan 2027; absolute max 8 weeks → 7 Feb 2027.
