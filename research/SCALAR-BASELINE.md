# Scalar baseline candidate (04) — 2026-12-08

Status: CANDIDATE, not accepted or released. Canon T-COR-01 v0.6. Owner: 04 quantitative approximation; recipients 01/05 and 03 for H_HORIZON.

Canon base: 0e2e9704fbd0d3721ac4ae45f6e2a9dd7d4047ab. SS parent: fa15398e6e89bf8b908924d2e1e5023a0f923776. Branch research/multidimensional only. No change to main or Canon.

## Claims and scope
- For upper resource requirements conservative acceptance implies reference acceptance; reference-feasible cases may be rejected. No inference to REPAIR or physical airworthiness.
- Direct two-point theorem: ordered selected fixed points, x0 > 0, 0 < epsilon < 1, kappa < 1-epsilon, secant inequality, scaled map at xs. No separate kappa >= 0 required. Compatibility wrapper retains original signature.
- Trajectory theorem: anchored one-sided inequality along iterates; kappa >= 0, positive denominator; no convergence claim. The paper uses invariant segment + contraction to pass to the limit.
- C0: D=[0,2], exact slope 1/4, f0(D)=[1,3/2], fs(D)=[8/7,12/7]. q=2/7, g=4/21, fixed points 4/3 and 8/5. Exact rational error = bound = 1/5. Negative control kappa=1 gives -1; cap 3/2 illustrates false rejection.
- eVTOL mathematical map from act_evtol.py: exact decimal constants and assumption 3.14159 < pi < 3.14160. D=[0,500] kg, epsilon in [0,0.1]. Nonnegative convex monotone hover and cruise branches and their maximum. Endpoint derivative bounds bound Lipschitz of each branch and of max; upper f0(401)<401 gives x0<401, upper fs(500)<=500 gives invariance. Fixed points unique in D by contraction; monotonicity plus fs>=f0 gives order (iterate fs from x0). Convexity gives secant at (x0,xs) <= secant at (401,500) for xs>x0. Rational enclosure proves kappa=0.4888 for two-point and 0.50 for full segment; not physical or float-error certification.
- Historical quadcopter JSON has f_reg(8)=1.053175261787756 < exact(8)=1.0531778573173212; no pointwise soundness claim for that stored numeric front until solver/enclosure audit. Historical eVTOL JSON provenance is reconstructed. Paper numerical values retained as illustrations, PDF not regenerated.

## Evidence
Actual original CI job: https://github.com/andreybashun/SoundSlices/actions/runs/44392315754/job/135112939906, 2026-11-18; checkout SHA fa15398e6e89bf8b908924d2e1e5023a0f923776; lake-package-directory: .; Elan: "error: no default toolchain configured."; exit 1; build skipped.
Only Lake config/toolchain/manifest are nested; Lean v4.36.0, Mathlib 525a38e5c26ec2ab1b41ace89de78513ef389bf1. Root and nested sources matched after whitespace removal. Removed unused import of root-only Basic in both copies. Root Main.lean is legacy, not a Lake target. CI needs nested package directory and explicit axiom gate.
Actual local Python 3.13.5 runs:
```
D=[0,2]; f0(D)=[1,3/2]; fs(D)=[8/7,12/7]
x0=4/3; xs=8/5; relative_error=1/5; bound=1/5; q=2/7; g=4/21
n=0; error=0; recursion_bound=0
n=1; error=4/21; recursion_bound=4/21
n=2; error=12/49; recursion_bound=12/49
n=3; error=268/1029; recursion_bound=268/1029
n=4; error=636/2401; recursion_bound=636/2401
n=5; error=13420/50421; recursion_bound=13420/50421
n=6; error=31356/117649; recursion_bound=31356/117649
n=7; error=658732/2470629; recursion_bound=658732/2470629
n=8; error=1537212/5764801; recursion_bound=1537212/5764801
n=9; error=32282476/121060821; recursion_bound=32282476/121060821
n=10; error=75326460/282475249; recursion_bound=75326460/282475249
cap=3/2; reference=ADMIT; conservative=REJECT (not a repair decision)
negative_control: kappa=1; denominator=-1/8; bound=-1; violates_bound=True
C0: PASS (exact rational arithmetic; not a Lean build)

D=[0,500] kg; epsilon in [0,1/10]
f0(0) lower=240.378920340; fs(500) upper at epsilon=.1=498.168191306
f0(401) upper=400.552299008; Lipschitz upper=0.498998464; secant upper=0.482826262
PASS: rational inequalities (displayed decimals rounded; exact comparisons above).
```
Local Lean/lake/elan unavailable, git ls-remote failed DNS. Actual Lean build and #print axioms profile not yet obtained. Candidate Lean proof source and C0 require real compilation; CI failure or missing profiles blocks acceptance. Run:
```bash
cmp SoundSlices.lean lean_formalization/SoundSlices.lean
cd lean_formalization
lake build
set -o pipefail
lake env lean SoundSlices.lean 2>&1 | tee core-axioms.log
lake env lean C0.lean 2>&1 | tee c0-axioms.log
python ../python_validation/check_axioms.py core-axioms.log c0-axioms.log
```
Allowed profile: subset of propext, Classical.choice, Quot.sound; no sorryAx, missing profiles fail. The allowlist is not an observed profile.
## Open obligations
1. Real build, profile, paper/Lean review, source/PDF regeneration and numeric historical audit. Candidate SHA is not accepted handoff SHA.
2. C1 only after scalar acceptance; 05 consumes exact accepted SHA.
3. H_HORIZON with 03: a uniform margin enclosure gives safe prefix only when uncertainty is accounted for and time/domain scenarios are covered. Quantitative first-passage error needs separate crossing/regularity assumptions (e.g. uniform transverse decrease near a unique threshold). No crossing on finite T is not infinity. Keep joint N/H/D admissible region. Separate observation uncertainty, model discrepancy, and computational error.
