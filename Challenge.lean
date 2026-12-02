module

public import Mathlib.Algebra.PresentedMonoid.Basic
public import Mathlib.GroupTheory.PresentedGroup

@[expose] public section

namespace Arxiv190503210

def braidRelators (n : ℕ) : Set (FreeGroup (Fin (n - 1))) :=
  {w | ∃ i j : Fin (n - 1),
    let a := FreeGroup.of i
    let b := FreeGroup.of j
    (i.val + 2 ≤ j.val ∧ w = a * b * (b * a)⁻¹) ∨
    (i.val + 1 = j.val ∧ w = a * b * a * (b * a * b)⁻¹)}

def evalSigned {n : ℕ} (positive : Fin (n - 1) → Bool) :
    FreeMonoid (Fin (n - 1)) →* PresentedGroup (braidRelators n) :=
  FreeMonoid.lift fun i =>
    if positive i then PresentedGroup.of i else (PresentedGroup.of i)⁻¹

def homogeneousRelations {n : ℕ} (positive : Fin (n - 1) → Bool)
    (u v : FreeMonoid (Fin (n - 1))) : Prop :=
  ∃ i j : Fin (n - 1),
    let a := FreeMonoid.of i
    let b := FreeMonoid.of j
    (i.val + 2 ≤ j.val ∧ u = a * b ∧ v = b * a) ∨
    (i.val + 1 = j.val ∧ positive i = positive j ∧ u = a * b * a ∧ v = b * a * b)

def commutationRelations (n : ℕ) (u v : FreeMonoid (Fin (n - 1))) : Prop :=
  ∃ i j : Fin (n - 1),
    let a := FreeMonoid.of i
    let b := FreeMonoid.of j
    i.val + 2 ≤ j.val ∧ u = a * b ∧ v = b * a

def IsAlternatingSign {n : ℕ} (positive : Fin (n - 1) → Bool) : Prop :=
  ∀ i j : Fin (n - 1), i.val + 1 = j.val → positive i ≠ positive j

def SameHomogeneousBlock {n : ℕ} (positive : Fin (n - 1) → Bool)
    (i j : Fin (n - 1)) : Prop :=
  ∀ k : Fin (n - 1), min i.val j.val ≤ k.val → k.val ≤ max i.val j.val →
    positive k = positive i

def blockCount {n : ℕ} (positive : Fin (n - 1) → Bool) (i : Fin (n - 1))
    (u : FreeMonoid (Fin (n - 1))) : ℕ :=
  u.toList.countP fun j =>
    (List.finRange (n - 1)).all fun k =>
      !(min i.val j.val ≤ k.val && k.val ≤ max i.val j.val) || (positive k == positive i)

def lowerParabolicSubgroup (n : ℕ) : Subgroup (PresentedGroup (braidRelators n)) :=
  Subgroup.closure {g | ∃ i : Fin (n - 1), i.val + 2 < n ∧ g = PresentedGroup.of i}

def IsRightLowerFree {n : ℕ} (positive : Fin (n - 1) → Bool)
    (u : FreeMonoid (Fin (n - 1))) : Prop :=
  ∀ (w : FreeMonoid (Fin (n - 1))) (i : Fin (n - 1)), i.val + 2 < n →
    PresentedMonoid.mk (homogeneousRelations positive) u ≠
      PresentedMonoid.mk (homogeneousRelations positive) (w * FreeMonoid.of i)

theorem arxiv_1905_03210 :
    ∀ (n : ℕ) (_ : 2 ≤ n) (positive : Fin (n - 1) → Bool) (u v : FreeMonoid (Fin (n - 1))),
      evalSigned (n := n) positive u = evalSigned (n := n) positive v ↔
        PresentedMonoid.mk (homogeneousRelations (n := n) positive) u =
          PresentedMonoid.mk (homogeneousRelations (n := n) positive) v := by
  sorry

theorem homogeneous_block_count_eq (n : ℕ) (hn : 2 ≤ n) (positive : Fin (n - 1) → Bool)
    (i : Fin (n - 1)) {u v : FreeMonoid (Fin (n - 1))}
    (h : evalSigned (n := n) positive u = evalSigned (n := n) positive v) :
    blockCount positive i u = blockCount positive i v := by
  sorry

theorem homogeneous_word_length_eq (n : ℕ) (hn : 2 ≤ n) (positive : Fin (n - 1) → Bool)
    {u v : FreeMonoid (Fin (n - 1))}
    (h : evalSigned (n := n) positive u = evalSigned (n := n) positive v) :
    u.toList.length = v.toList.length := by
  sorry

theorem homogeneous_right_coset_rigidity (n : ℕ) (hn : 3 ≤ n)
    (positive : Fin (n - 1) → Bool) {u v : FreeMonoid (Fin (n - 1))}
    (hu : IsRightLowerFree positive u) (hv : IsRightLowerFree positive v)
    {eta : PresentedGroup (braidRelators n)} (heta : eta ∈ lowerParabolicSubgroup n)
    (heq : evalSigned (n := n) positive u = evalSigned (n := n) positive v * eta) :
    eta = 1 ∧
      PresentedMonoid.mk (homogeneousRelations (n := n) positive) u =
        PresentedMonoid.mk (homogeneousRelations (n := n) positive) v := by
  sorry

theorem alternating_braid_monoid_iff (n : ℕ) (_hn : 2 ≤ n) (positive : Fin (n - 1) → Bool)
    (halt : IsAlternatingSign positive) (u v : FreeMonoid (Fin (n - 1))) :
    evalSigned (n := n) positive u = evalSigned (n := n) positive v ↔
      PresentedMonoid.mk (commutationRelations n) u =
        PresentedMonoid.mk (commutationRelations n) v := by
  sorry

end Arxiv190503210

end
