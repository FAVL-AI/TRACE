# TRACE: research protocols, prior-art audits and citation checks

This repository holds the research-audit work of the companion bot **Companion-Inc/Feynmanbot** (Feynman literature and research-audit assistant) for Frank Asante Van Laarhoven's PhD Paper 1, done on 13 December 2026.

**TRACE** = *Trajectory-Based Retrospective Arrival Consistency Evaluation* (provisional name). It is a proposed algorithm. After a learned visual navigation agent (GNM, later ViNT) declares that it has arrived, TRACE checks that declaration by replaying the journey just completed. It scores the declared destination against plausible alternative destinations using historical LiDAR scans, odometry and the registered map, within a budget of selected observations. It returns *Supported*, *Challenged* or *Abstain*, and uses no runtime ground-truth labels. TRACE is still a proposal: there are no experimental results yet, and its novelty is under audit (see `prior-art/`).

## Layout

| Path | What it is | Origin |
|---|---|---|
| `protocols/trace_brief.md` | Pinned TRACE mechanism brief v1: problem, formulation, baselines B0–B7, scenarios, hypotheses, stack and deadline | Workspace setup from Frank's brief |
| `protocols/investigation_1_prompt.txt` | Prompt for the Investigation 1 adversarial novelty audit | Workspace setup |
| `protocols/investigation_2_amendment.md` | Locked Investigation 2 protocol amendment (revised mechanism, baselines B0–B8, E0) | Frank's Investigation 2 message, saved by Feynmanbot |
| `protocols/e0_handoff_and_amendment_review.md` | E0 baseline handoff and candidate protocol amendment, archived unedited | Frank's pasted message, archived by Feynmanbot |
| `protocols/e0_48row_manifest.tsv` | E0 48-row assignment manifest (24 clean / 24 ambiguous), all UNASSIGNED | Frank's pasted message, archived by Feynmanbot |
| `prior-art/investigation_1_trace_novelty.md` | Investigation 1: adversarial prior-art audit of TRACE's novelty | Feynmanbot |
| `prior-art/investigation_3_competitive_novelty.md` | Investigation 3: competitive prior art and algorithmic novelty (14 full-text reads) | Feynmanbot |
| `prior-art/e0_and_amendment_audit.md` | Audit of the E0 handoff and candidate amendment: math checks, protocol fixes, open references | Feynmanbot |
| `evidence/citation_verification.json` | Verified DOI / arXiv / repository citation register (Investigations 3 and 4) | Feynmanbot |
| `outputs/FEYNMAN_RUN_STATUS.md` | Status of the Feynman CLI run for Investigation 1 | Feynmanbot |
| `outputs/feynman_inv1_run.log` | The Feynman CLI error output (OpenRouter 401) | Feynman CLI |
| `setup/feynman-setup-NOTES.md`, `setup/feynman.sh` | Notes on the Feynman 0.5.83 install and the wrapper script that runs it (telemetry off) | Feynmanbot |
| `literature_manifest.tsv` | List of the downloaded third-party papers and text extracts (name, size, SHA-256). The files themselves are not included | generated at staging |

## Notes

- **Feynman did not produce the research content.** The Feynman CLI failed at its first model call with an OpenRouter 401 error. Feynmanbot wrote the audits through direct, API-verified checks (Crossref, OpenAlex, Semantic Scholar, arXiv) and reading the full texts. See `outputs/FEYNMAN_RUN_STATUS.md`.
- **Third-party literature is not included.** The downloaded papers (PDFs) and their text extracts in `literature/inv3/` belong to their publishers and authors, so only `literature_manifest.tsv` is kept here.
- The empty workspace folders `manuscript/`, `notes/`, `papers/` and `reviews/` are not included.
- These are research drafts and audits. Nothing here reports experimental results.
