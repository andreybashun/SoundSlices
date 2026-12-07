# SS-ABS v0.1 — abstraction and composition pilot (05)

Status: mathematical candidate and exact executable controls; Lean BLOCKED_ENVIRONMENT; no physical or operational approval. Owner 05; recipients 01/04/06. T-COR-01 v0.6.

## 0. Version and boundary (extended step 0)

- Canon launch base: [0e2e9704fbd0d3721ac4ae45f6e2a9dd7d4047ab](https://github.com/andreybashun/Canon/tree/0e2e9704fbd0d3721ac4ae45f6e2a9dd7d4047ab).
- Canon 01 subsequently advanced to [433093bddd44a62d7a5a76b176c924c4f729d80e](https://github.com/andreybashun/Canon/tree/433093bddd44a62d7a5a76b176c924c4f729d80e): FIRST-EXAMPLE and checks reviewed, adopted as the horizon interface, not a replacement for subject C3.
- SS original base and 05 pre-write head: fa15398e6e89bf8b908924d2e1e5023a0f923776. 04 was observed at the same SHA. The corrected scalar base is pending 04 acceptance; do not treat original CI as passing. Paper §2 reverses the conservative acceptance direction; §Formalization status incorrectly says the positive denominator condition is unused. No changes to existing scalar proofs, article, main, Canon core or gate.
- Source tree contained no AGENTS.md; README, Lean toolchain, lakefile and CI read. Existing README success claims are not current build evidence.
- Supports P-CAN-02/03/04/05, F2/F3/F4/F5. Interface/transfer only, not general Canon passport (01), concrete ports (02), physics (03), numerical generalization (04), system test (06).
- Languages: typed sets/relations, ordered real state, rational arithmetic controls, isolated Lean candidate. Physical applicability and process-effect comparison remain independent. A theorem conditional on a witness does not establish that the witness exists in the aircraft case.

## 1. Core interface and first obligation SS-ABS-01

Freeze context c (object, data/model/weights versions, units, coordinates, scenario, domain). X is the reference input state space; R the representation language; gamma: R -> P(X). D subset X is model domain. q: D -> Y is the declared reference query (not physical truth); (Y, <=) a preorder, partial order when least/unique values are needed. L,U: R -> Y. A metric and width/error bound are separate, optional only if justified for the claim.

Applicability: gamma(r) nonempty, gamma(r) subset D, observed compatible set K subset gamma(r), with independently justified coverage of the real state by K. No silent default for unknown; contradiction, unbounded query, missing evidence cannot yield admissibility.

SoundAt: for every x in gamma(r), L(r) <= q(x) <= U(r). For a downward-closed predicate Safe, Safe(U) implies Safe(q(x)); for upward-closed Safe use L. Proof: transitivity/closure. False rejection is permitted; false acceptance relative to the declared reference is not. For incomparable quantities or nonmonotone predicates use a certified output set B(r) containing q[gamma(r)] and verify all B(r) satisfy the criterion. Keep applicability evidence, bound evidence and physical/operational evidence distinct.

Lean Spec uses a total ref with a separately checked domain; values outside D have no asserted meaning. The transfer lemmas require the membership witness explicitly. It is not a passport schema.

## 2. Three compositions; three layers of claim

Exact reference relation R_AB, R_BC: typed relational composition exists by an intermediate witness, with association for matching types. Sound transport for functions: f[gamma_A(r)] subset gamma_B(fhat(r)); g[gamma_B(s)] subset gamma_C(ghat(s)). If the intermediate concretization is within g's domain, then (g o f)[gamma_A(r)] subset gamma_C(ghat(fhat(r))). Proof: apply the first inclusion and then the second to the same witness. Domains, versions, identities, units, interfaces and shared assumptions must agree. For pointwise interval maps on a common order, endpoints can be propagated through a monotone downstream map; otherwise use a certified range extension, not just endpoints.

Parallel: component simulations imply product simulation with matching joint domain. A Cartesian product of marginal sets is a sound outer approximation for a correlated joint set, not an exact joint representation. Preserve shared inputs/constraints with a fiber product/join; prove nonemptiness and compatibility. Exact product only for independent admissible choices or explicit joint semantics.

Quantitative: in compatible metric spaces, uniform per-input errors delta_f, delta_g and a Lipschitz constant L_g for the reference g on a common domain containing both intermediate values yield error <= L_g*delta_f+delta_g by the triangle inequality. Parallel max metric gives max(delta_f,delta_g) under the analogous conditions. No metric error follows merely from sound inclusion; feedback needs a separate stability or residual estimate (04).

Feedback: choose least-fixed-point semantics, not existential trace of arbitrary relations. On a common complete lattice D, monotone self-maps F-,F0,F+ with pointwise F- <= F0 <= F+ have lfp(F-) <= lfp(F0) <= lfp(F+). Proof: the least fixed point of F0 is pre-fixed for F-, and the least fixed point of F+ is pre-fixed for F0. Tarski supplies least pre-fixed witnesses. Kleene iteration from bottom additionally needs preservation of suprema of increasing omega chains; no finite stopping follows. A separate output map requires monotonicity and pointwise bounds (or a range certificate); state order alone does not transfer an arbitrary query. If only an upper pre-fixed point u exists, lfp(F0) <= u under Tarski assumptions; a post-fixed point alone need not lower-bound lfp.

Bekic: for monotone f:X×Y->X, g:X×Y->Y on complete lattices, define y*(x)=lfp_y g(x,y), which is monotone in x; x*=lfp_x f(x,y*(x)). Then (x*,y*(x*)) is the simultaneous least fixed point. Proof: pair is fixed. For any pre-fixed (a,b), y*(a)<=b, hence f(a,y*(a))<=f(a,b)<=a; thus x*<=a and y*(x*)<=y*(a)<=b. This proves leastness. Hyland/Hasegawa theorem 5.1: Conway operator and trace correspond in a category with finite products. Our proof is an order-theoretic instance; a traced category of actual certified Canon interfaces, closure of domain restrictions and preservation of certificates under all trace equations are NOT established.

Obligations (principle of washer): composite ledger = scoped component obligations + new seam/domain/feedback/metric obligations, preserving versions, owners, evidence and invalidation dependencies. Reuse only in unchanged applicable contexts; union is a bookkeeping operation, not proof of discharge or general Canon closure. 01 owns the general ledger rules, 02 concrete ports.

## 3. Same C0/C1 as 04

Reference [CONTROL-EXAMPLES](https://github.com/andreybashun/Canon/blob/0e2e9704fbd0d3721ac4ae45f6e2a9dd7d4047ab/docs/CONTROL-EXAMPLES.md).
Choose D=[0,2]^n over reals, n=1 or 2, with product order. This closed box is a complete lattice, contains the fixed points; all maps are nonnegative, monotone affine self-maps. For d in {9/8,1,7/8}, maps F_d are divided by d. Nonnegative coefficients and d>0 give monotonicity. Numerator is nonnegative, so F_(9/8)<=F_1<=F_(7/8). Maximum value at top is at most (1+2/4)/(7/8)=12/7<2; bottom maps to nonnegative points. Sup norm maximum row sum <=(1/4)/(7/8)=2/7<1, so each map is a contraction on a closed complete metric box; unique fixed point, hence lfp. Also uniqueness on the stated nonnegative domain follows from the affine equations. Restricting the proof to this box is an explicit pilot decision, not a change to C0.

C0: F_d(x)=(x/4+1)/d; x*=1/(d-1/4). The common C0 reference is 4/3 and upper slice 8/5 (relative error 1/5); lower 8/7 is a supplementary symmetric slice, not a change to the shared reference. Width 16/35. Threshold 3/2 accepts the reference and rejects the upper slice: conservative false rejection, not false admission.

C1: d*x=1+y/4; d*y=1+x/8. With a=1/4,b=1/8, joint fixed point ((d+a)/(d²-ab),(d+b)/(d²-ab)). Substitution y=(1+bx)/d gives x=(1+a/d)/(d-ab/d); the other elimination is symmetric. Positive determinant for all three d. Thus joint and either nested solution agree, with monotone inner maps. Component brackets: (88/79,80/79) <= (40/31,36/31) <= (72/47,64/47). Component widths (1552/3713,1296/3713); max width 1552/3713. These are exact example widths, not a general multidimensional error theorem. Reference query is the selected unique fixed point and representation stores the operator pair, common context and proof obligations. For uncertain inputs use the set of all reference solutions under the admitted contexts; this pilot has a singleton reference input.

The executable exact arithmetic checks domain endpoints, coefficient signs, denominator, contraction constants, fixed equations, both elimination orders, bracket, direction and negative controls. The Lean candidate covers generic transport, conditional lfp bracket and exact rational equalities; its general real self-map/leastness proof and Bekic formalization remain open. Rational checks are not Lean verification.

## 4. Spatial instance: sufficient local construction

Use a fixed canonical root and one context; regions are finite unions of regular octant cells with the agreed boundary convention (or a region poset closed under finite intersections), arrows inclusions, covers finite families whose union is the region. This yields the ordinary cover site on that region poset (identity, pullback/intersection, transitive covers). X(U)=all functions U->V (or typed fields with explicit boundary traces); restriction is ordinary function restriction. For function fields on the region site, compatible local functions agreeing on overlaps uniquely glue by assigning the common value at each point. For half-open disjoint cells, interface trace constraints are separate; continuity/PDE constraints are not automatically local or gluable. Global admissibility and physical applicability are additional constraints.

For pure structural refinement keep the same state universe: parent predicate P on X(U) is retained on the joint tuple of restrictions via the gluing bijection. Then gamma_new=gamma_old by both inclusions. New justified observation E gives gamma_new=gamma_old intersect E; nonempty/coverage must be re-established, not presumed. Dropping cross-child correlations changes the set: a parent with exactly one occupied binary octant has 8 possible assignments, each child marginal is {0,1}, their independent product admits 256 including all-zero. Executed finite toy check, not a physical area model or C2 completion. Site/sheaf status is for raw fields, not proved for constrained Canon records, PDE solutions or certificates. Adapters CAE/CFD retain native grids and need range inclusion q_ref[gamma(r)] subset q_hat(T(r)), including discretization and solver errors, no universal convergence from octree refinement alone.

## 5. Time and horizon: aligned to 01

Distinct types: solver iteration k at fixed c; physical evolution t and trajectory; fleet/local weight version v; hash/history order is another type. Changing weights invalidates affected assumptions; it is not time integration or a free information refinement.

Read [FIRST-EXAMPLE §4–5](https://github.com/andreybashun/Canon/blob/433093bddd44a62d7a5a76b176c924c4f729d80e/docs/FIRST-EXAMPLE.md). With d-<=d_ref<=d+ on the entire [0,T] and failure d>=1, hitting sets are nested in reverse order. Their first hitting times satisfy tau(d+)<=tau(d_ref)<=tau(d-) where finite first hits exist; safety before the lower bound excludes the hitting endpoint. If d+<1 throughout [0,T], safe through T, not infinite lifetime. Unknown/unproved crossing is different from a certified no-hit window. For robust query use the same nonempty states/scenarios and same functional. Quantitative horizon error needs additional hypotheses; vertical error epsilon on a linear function of slope v>0 moves the crossing by epsilon/v; no bound solely from epsilon. The affine toy check from 01 gives tau_raw=4, tau_lang=3, tau_cert=5/2, upper for tau_lang=7/2. The bracket is for tau_lang, not tau_raw. No subject C3, physical N/H/D or engineering outcome asserted. Transfer of the state bound to the whole trajectory and criterion remains H_HORIZON, shared with 03/04/01.

## 6. Evidence status and attacks

| Known result and conditions | Our instance / status | Open hypothesis or obligation |
|---|---|---|
| Inclusion and downward/upward closure | SS-ABS-01 elementary mathematical proof; Lean candidate | Applicability, actual input coverage and physical decision predicate |
| Sequential/parallel relation simulation | Elementary proof; Lean candidate for functional case | Typed ports, domain/seam check, joint correlations, general ledger |
| Tarski on complete lattice and monotone self-maps; Kleene with omega continuity | C0/C1 box and affine map proof; exact controls PASS; conditional Lean witness theorem | Lean build; arbitrary state domains, finite termination |
| Bekic on product complete lattices | Proof above and exact C1 both eliminations | Machine proof and actual physical loop conditions |
| Hyland/Hasegawa, Conway operator and finite products | Known theorem; order-theoretic specialization only | Actual category of certified interfaces, trace/uniformity, domain preservation |
| MCDP/UDP, CPOs, monotone Scott-continuous resource maps and antichain order | Known applicable construction for resource co-design; C0/C1 not declared full UDPs | Define resource/functionality ports, order/feasibility witness, robust versus worst-case front, metric bridge |
| Sheaf axiom on cover site | Raw function fields glue; finite occupancy check PASS | Descent for constrained records, physical trace and global constraints |
| Horizon monotonicity by hitting-set inclusion | Aligned 01; exact arithmetic regression only | Whole trajectory envelope from 03/04, data and actual joint N/H/D |

Counterexamples: Boolean negation has no fixed point. Identity on {0,1} has fixed point 1, but lfp=0, so a post-fixed point is not generally a lower bound. On [0,2], F(x)=(x+1)/2 for x<1 and F(x)=2 otherwise is monotone but not omega-continuous: iteration from 0 tends to 1, which is not fixed. Nonmonotone g(x)=(x-1)^2 on [0,2] has endpoints both 1 and interior 0; endpoint-only propagation fails. Denominator condition: C0 also admits loose Lipschitz constant 1, then formula gives -1 while actual relative error 1/5. Octant marginals lose correlations as above. A Pareto point alone supplies none of the composition or applicability proofs.

MCDP/UDP: their order on antichains uses reverse inclusion of upward closures. If resource bounds h-<=h0<=h+, the corresponding feasible upper sets satisfy up(h+) subset up(h0) subset up(h-). A budget in up(h+) is conservative relative to the modeled feasibility; a common robust implementation still needs its own witness. No claim that arbitrary pointwise SS intervals constitute UDP or preserve optimization error.

References:
- https://arxiv.org/abs/1512.08055 (Censi, v7; abstract)
- https://arxiv.org/abs/1609.03103 (Censi, v2, §§II–V)
- https://www.kurims.kyoto-u.ac.jp/~hassei/papers/uniform.pdf (Hasegawa, §5, Thms 5.1–5.2)
- https://stacks.math.columbia.edu/tag/00VL (Def. 7.7.1)

## 7. Reproduce, handoff and nonclaims

From repository root:
    node research/abstract_semantics/check.mjs

The exact function was executed in a JavaScript V8 environment before serialization; result.json records that execution. Node command is the reproducible entry point, not a claimed local Node run. No floating-point approximations. Isolated Lean file:
    cd lean_formalization
    lake env lean SSAbstractPilot.lean

Lean and Lake unavailable in the execution environment; no axiom profile or compilation claim. Candidate uses Mathlib directly, no scalar library import; toolchain on original base v4.36.0. After 04 accepts its scalar base, explicitly reconcile both branches on one SHA, rerun checks and obtain Lean build and axiom outputs. Do not expand the trusted base until review.

Handoff 01: semantic scope, seam ledger and site instance; accept or adjust as interface candidate, not a new universal Canon schema.
Handoff 04: same C0/C1, least-fixed-point domain, exact width and two elimination orders; general error and agreed scalar base remain with 04.
Handoff 06: gamma semantics, explicit nonempty/domain/coverage checks, preservation of parent dependencies and separate context versions; integrate only as synthetic protocol, not a physical clearance.
03: H_HORIZON bridge pending trajectory and criterion contract.
This branch artifact is the handoff; no messages have been sent to other chats.

### Post-publication synchronization check (same session)

05 artifact commit: e508b2a7b5adce0f651c2e692d100763b5dfbb0c; remote ref and four-file delta verified. SoundSlices/main remained at fa15398e6e89bf8b908924d2e1e5023a0f923776. 04 advanced during this session to [52b3be4cc2df8680b38b9fd582b82dd708700649](https://github.com/andreybashun/SoundSlices/tree/52b3be4cc2df8680b38b9fd582b82dd708700649). Its [SCALAR-BASELINE](https://github.com/andreybashun/SoundSlices/blob/52b3be4cc2df8680b38b9fd582b82dd708700649/research/SCALAR-BASELINE.md) explicitly says CANDIDATE, not accepted; C0 uses the same D=[0,2], x0=4/3, xs=8/5, q=2/7, relative error=1/5. GitHub push workflow 47931408011 reported completed/failure; cause of this new run was not investigated in 05. Do not merge or consume this candidate as accepted common base. C1 above is independent synthetic control on original revision, not an accepted downstream certificate.

Actual shell checks in 05: lean --version, lake --version, elan --version and lake env lean SSAbstractPilot.lean all exited 127 (command not found); no compilation occurred. Readback of isolated Lean file found 11 #print axioms directives and no sorry token, only static checks. No observed axiom profile. Exact rational check result read back: 57 passed. 
