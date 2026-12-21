# AGENTS.md

## Shared workflow dependency

- This paper repository is the primary context. Read
  `.agent/shared/AGENTS.shared.md`; local scientific instructions in this file
  override shared workflow defaults.
- The reusable core is pinned as the `.agent/shared` Git submodule. Route work
  with `tools/agentctl route "<task>"`; shared skills are canonical under
  `.agent/shared/skills/`, and paper-specific skills belong under
  `agent_local/skills/` with distinct names.
- Do not inspect sibling paper repositories unless John explicitly requests it
  or `research-dependencies.yml` declares the exact pinned source needed.

## Portable agent environment

- Treat this file as the sole universal entry point for agent work.
- Resolve every operational path from this repository root. Do not record user
  home directories, sibling-repository paths, or machine-specific locations in
  tracked files.
- At the first relevant query, run `tools/agentctl route "<query>"` and use
  the smallest applicable skill and dependency profile.
- Keep generated environments, LaTeX output, caches, and run data in ignored
  runtime directories. Commit source, references, instructions, and intended
  publication artifacts only.

## Commit messages as process logs

- For every request to create a commit, use
  `.agent/shared/skills/commit/SKILL.md`.
- Draft the commit body from recoverable session history before writing its
  header. Use the sections `Summary`, `What changed & why`, `Alternatives
  considered`, `Dead ends & backtracks`, `Open questions`, and `Next steps`.
- In `Summary`, record the AI model or models and sanitized, non-secret session
  identifier or identifiers that contributed to the commit. The hooks reject
  ordinary commits that omit either field or substitute an unknown placeholder.
- Install tracked hooks after every fresh clone or worktree with
  `tools/agentctl hooks install`.

## Agent skill registration

The pinned `.agent/shared/skills` catalog is canonical. Preserve paper-local
skills in `agent_local/skills`. Use the managed shared workflow setup below;
Biot-specific routing, checklists and the MOOSE failure runbook are in
`agent_local/workflows/`; where a shared skill names `agent_workflows/...`,
read the same file under `agent_local/workflows/`.

## Project scope

- Read `VISION.md` and check `git status --short` before editing.
- This repository owns a self-contained theoretical paper on an anisotropic
  finite-deformation Biot tensor for one deformable solid and one fluid.
- The canonical manuscript root is `main.tex`; `references.bib` is its sole
  bibliography. There is no dependency on the parent nonlinear-Biot repository.

## Author prose, notation, and derivation

- Read `agent_local/author_style_profile.md` before editing manuscript text, captions,
  tables, documentation, or agent instructions. Read `main.tex`, including
  its macros, before interpreting included equations.
- Use `\mathbb{}` for fourth-order tensor symbols, including stiffnesses
  and compliances. Use upright bold `\mathbf{}` for second-order tensors
  and vectors. Do not use `\bm` or `\boldsymbol` for tensor symbols.
  Preserve Greek symbols through a suitable upright math-font configuration
  and verify the rendered glyphs. Scalars remain distinct from tensors.
- Reuse the established physical symbols. Do not introduce helper variables
  unless essential to the requested result or explicitly approved by John.
- Begin with the physical purpose, give the equation, define its symbols
  locally, and explain the consequence. Use ordinary technical English.
  Explain necessary mechanics terms instead of compressing steps into jargon.
- In constitutive reconstruction, begin from volume-fraction-weighted Cauchy
  stress and reversible work. Identify the held-fixed variables and volume
  used to normalize every energy. Derive the equivalent volumetric energy
  before differentiating it to obtain pressure coupling.
- Test the full spatial tensor balance separately from its trace. Agreement
  with a scalar mineral equation cannot establish a tensor extension.
  Identify additional assumptions where they first enter the derivation.
- Keep drafting history and reviewer responses out of the manuscript.
- Preserve `% AGENT-LOCK-BEGIN` / `% AGENT-LOCK-END` regions unless the user
  names them as edit targets. Use automatic delimiter sizing and `align` for
  multistep equalities, with no multiline block inside one visible delimiter.
- Adapted companion skills are under `agent_local/skills/biot-*/SKILL.md`.
  Their distinct names preserve the shared skills as canonical. The transfer
  record is `provenance/companion-guidance-transfer.md`.

## Manuscript editing and build

- Preserve TeX semantics, equation labels, citations, and the distinction
  between finite-deformation kinematics and the small-strain stiffness-tensor
  specialization.
- Do not describe a calibration as "matched." State the condition it enforces
  or the quantities it is calibrated to reproduce.
- Number and descriptively label every displayed equation introduced by an
  agent. Use `align` for multi-step derivations.
- Verify citation-backed claims against the cited full text. Keep PDFs under
  `references/pdfs/`, notes under `references/notes/`, and retrieval state in
  `.agent-runtime/research/`.
- After every source edit, run

  ```sh
  latexmk -lualatex -interaction=nonstopmode -halt-on-error \
    -outdir=build main.tex
  ```

- Inspect warnings and affected pages. Generated output belongs only in
  `build/` and is never committed.
- Run `tools/agentctl check --profile manuscript` for manuscript tooling and
  the smallest focused validation appropriate to the change.

<!-- shared-research-workflow:start -->
## Shared research workflow

Read this repository's `AGENTS.md` and `.agent/shared/AGENTS.shared.md`.
Local scientific scope, source authority, author decisions and acceptance rules
remain controlling. Shared skills are canonical in `.agent/shared/skills/`;
project-specific skills remain in `agent_local/skills/`. OpenCode loads both in
place through `opencode.json`; no copies are made.
Route substantive work with `python3 .agent/shared/tools/agentctl route "<task>"`.
Use the four conditional collaboration checkpoints in `AGENTS.shared.md` when
resuming, applying author corrections, diagnosing numerics or repeating reviews.
After cloning and initializing the pinned submodule, run
`python3 .agent/shared/tools/sync_agent_workflows.py`; use `--check` to audit.
Installation does not authorize manuscript edits, simulations or publication.
<!-- shared-research-workflow:end -->

## Compute: use Slurm

All heavy research compute goes through Slurm; read `~/projects/research/COMPUTE.md` in full
before running anything. Heavy means more than 2 cores, more than ~2 GB, or longer than ~5 min
(MOOSE runs, sweeps, convergence studies, MPI, large Python, `make -j` builds). Submit it with
`sbatch` or `srun` and always give `-J`, `-c`/`-n`, `--mem` (past `sacct` MaxRSS + 25%), `-t` and
`-o` (with `%j`). Never use `nohup`, `&`, `setsid`, `systemd-run`, `tmux` or chain/poll-launch
scripts: use job arrays with `%N` for sweeps and `--dependency` for chains. Never size work to
`nproc`; Krige keeps 2 cores and 28 GB reserved for the harnesses. Krige builds are arm64.
Do not submit jobs until a "compute resumed" notice follows the Krige UID maintenance.
