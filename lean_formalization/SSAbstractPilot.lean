import Mathlib

/-! Isolated research candidate. Not imported by the scalar base.
    No claim of a successful Lean build. -/
namespace SSAbstractPilot

structure Spec (X R Y : Type*) [Preorder Y] where
  dom : Set X
  ref : X → Y
  gamma : R → Set X
  lower : R → Y
  upper : R → Y

def Applicable {X R Y : Type*} [Preorder Y] (s : Spec X R Y) (r : R) : Prop :=
  (s.gamma r).Nonempty ∧ s.gamma r ⊆ s.dom

def SoundAt {X R Y : Type*} [Preorder Y] (s : Spec X R Y) (r : R) : Prop :=
  ∀ x ∈ s.gamma r, s.lower r ≤ s.ref x ∧ s.ref x ≤ s.upper r

theorem transfer_down {X R Y : Type*} [Preorder Y]
    (s : Spec X R Y) (r : R) (ok : Y → Prop)
    (down : ∀ a b, a ≤ b → ok b → ok a)
    (_app : Applicable s r) (hs : SoundAt s r)
    (hu : ok (s.upper r)) (x : X) (hx : x ∈ s.gamma r) :
    ok (s.ref x) :=
  down _ _ (hs x hx).2 hu

theorem transfer_up {X R Y : Type*} [Preorder Y]
    (s : Spec X R Y) (r : R) (ok : Y → Prop)
    (up : ∀ a b, a ≤ b → ok a → ok b)
    (_app : Applicable s r) (hs : SoundAt s r)
    (hl : ok (s.lower r)) (x : X) (hx : x ∈ s.gamma r) :
    ok (s.ref x) :=
  up _ _ (hs x hx).1 hl

def Sim {X R Y S : Type*} (rel : X → R → Prop)
    (rel' : Y → S → Prop) (f : X → Y) (g : R → S) : Prop :=
  ∀ x r, rel x r → rel' (f x) (g r)

theorem sequential {X R Y S Z T : Type*}
    (rx : X → R → Prop) (ry : Y → S → Prop) (rz : Z → T → Prop)
    (f : X → Y) (f' : R → S) (g : Y → Z) (g' : S → T)
    (hf : Sim rx ry f f') (hg : Sim ry rz g g') :
    Sim rx rz (g ∘ f) (g' ∘ f') := by
  intro x r hx
  exact hg _ _ (hf _ _ hx)

theorem parallel {X R Y S X' R' Y' S' : Type*}
    (rx : X → R → Prop) (ry : Y → S → Prop)
    (rx' : X' → R' → Prop) (ry' : Y' → S' → Prop)
    (f : X → Y) (g : R → S) (f' : X' → Y') (g' : R' → S')
    (hf : Sim rx ry f g) (hg : Sim rx' ry' f' g') :
    Sim (fun (x : X × X') (r : R × R') => rx x.1 r.1 ∧ rx' x.2 r.2)
        (fun (y : Y × Y') (s : S × S') => ry y.1 s.1 ∧ ry' y.2 s.2)
        (fun x => (f x.1, f' x.2)) (fun r => (g r.1, g' r.2)) := by
  intro x r h
  exact ⟨hf _ _ h.1, hg _ _ h.2⟩

-- Tarski-style witness: being a fixed point alone is not enough.
-- Existence is a separate obligation, not assumed for arbitrary maps.
structure LeastWitness {D : Type*} [Preorder D] (F : D → D) (p : D) : Prop where
  fixed : F p = p
  below_prefixed : ∀ z, F z ≤ z → p ≤ z

theorem least_mono {D : Type*} [Preorder D] {F G : D → D} {p r : D}
    (hFG : ∀ x, F x ≤ G x) (hp : LeastWitness F p)
    (hr : LeastWitness G r) : p ≤ r :=
  hp.below_prefixed r (calc
    F r ≤ G r := hFG r
    _ = r := hr.fixed)

theorem feedback_bracket {D : Type*} [Preorder D]
    {F G H : D → D} {l x u : D}
    (hFG : ∀ z, F z ≤ G z) (hGH : ∀ z, G z ≤ H z)
    (hl : LeastWitness F l) (hx : LeastWitness G x)
    (hu : LeastWitness H u) : l ≤ x ∧ x ≤ u :=
  ⟨least_mono hFG hl hx, least_mono hGH hx hu⟩

def c0 (d x : ℚ) : ℚ := (x / 4 + 1) / d

def c1 (d : ℚ) (p : ℚ × ℚ) : ℚ × ℚ :=
  ((p.2 / 4 + 1) / d, (p.1 / 8 + 1) / d)

theorem c0_exact :
    c0 (9/8) (8/7) = 8/7 ∧ c0 1 (4/3) = 4/3 ∧
    c0 (7/8) (8/5) = 8/5 ∧ (8/7 : ℚ) ≤ 4/3 ∧ (4/3 : ℚ) ≤ 8/5 := by
  norm_num [c0]

theorem c1_lower : c1 (9/8) (88/79, 80/79) = (88/79, 80/79) := by
  apply Prod.ext <;> norm_num [c1]

theorem c1_ref : c1 1 (40/31, 36/31) = (40/31, 36/31) := by
  apply Prod.ext <;> norm_num [c1]

theorem c1_upper : c1 (7/8) (72/47, 64/47) = (72/47, 64/47) := by
  apply Prod.ext <;> norm_num [c1]

theorem c1_order :
    (88/79 : ℚ) ≤ 40/31 ∧ (40/31 : ℚ) ≤ 72/47 ∧
    (80/79 : ℚ) ≤ 36/31 ∧ (36/31 : ℚ) ≤ 64/47 := by
  norm_num

#print axioms transfer_down
#print axioms transfer_up
#print axioms sequential
#print axioms parallel
#print axioms least_mono
#print axioms feedback_bracket
#print axioms c0_exact
#print axioms c1_lower
#print axioms c1_ref
#print axioms c1_upper
#print axioms c1_order

end SSAbstractPilot
