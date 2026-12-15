import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Fin

/-!
MFCS 2026, Question 17. Natural entries count arcs. The tournament identity
forces the diagonal to vanish and gives one arc on each unordered pair.
-/
namespace TripleInversions
open Finset

abbrev V := Fin 6
abbrev Graph := V → V → ℕ

theorem sum_comm {s t : Finset V} {f : V → V → ℕ} :
    (∑ x ∈ s, ∑ y ∈ t, f x y) = ∑ y ∈ t, ∑ x ∈ s, f x y := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp only [sum_insert ha, ih, sum_add_distrib]

def Tournament (D : Graph) : Prop :=
  ∀ i j, D i j + D j i = if i = j then 0 else 1

def score (D : Graph) (i : V) := ∑ j, D i j

def invert (D : Graph) (S : Finset V) : Graph :=
  fun i j => if i ∈ S ∧ j ∈ S then D j i else D i j

inductive Reach (D : Graph) (p : ℕ) : Graph → Prop
  | start : Reach D p D
  | step {E : Graph} {S : Finset V} :
      Reach D p E → S.card = p → Reach D p (invert E S)

def Proper (S : Finset V) := 0 < S.card ∧ S.card < 6

def cut (D : Graph) (S : Finset V) := ∑ i ∈ S, ∑ j ∈ Sᶜ, D i j

def boundary (D : Graph) (S : Finset V) := cut D S + cut D Sᶜ

def EdgeConnected (D : Graph) (r : ℕ) :=
  ∀ S, Proper S → r ≤ boundary D S

def ArcStrong (D : Graph) (k : ℕ) :=
  ∀ S, Proper S → k ≤ cut D S ∧ k ≤ cut D Sᶜ

/-- The parts other than Y form a nonempty disjoint family.
The last congruence doubles the paper's odd integer condition. -/
def Obstruction (D : Graph) (k : ℕ) :=
  ∃ (P : Finset (Finset V)) (X : Finset V),
    P.Nonempty ∧ Xᶜ.Nonempty ∧
    (∀ i, i ∈ X ↔ ∃ S ∈ P, i ∈ S) ∧
    (∀ A ∈ P, ∀ B ∈ P, A ≠ B → Disjoint A B) ∧
    (∀ A ∈ P, Proper A ∧ boundary D A = 2*k) ∧
    (∀ i ∈ X, ∀ j ∈ Xᶜ, D i j + D j i = 1) ∧
    (2 * cut D X) % 4 = (X.card * Xᶜ.card + 2) % 4

variable {D : Graph}

theorem diag (h : Tournament D) (i : V) : D i i = 0 := by
  have e := h i i
  rw [if_pos rfl] at e
  omega

theorem inverted (h : Tournament D) (S : Finset V) : Tournament (invert D S) := by
  intro i j
  by_cases e : i ∈ S ∧ j ∈ S
  · simp only [invert, if_pos e, if_pos (And.intro e.2 e.1), Nat.add_comm (D j i)]
    exact h i j
  · have f : ¬(j ∈ S ∧ i ∈ S) := fun a => e ⟨a.2, a.1⟩
    simp only [invert, if_neg e, if_neg f]
    exact h i j

theorem degrees (h : Tournament D) {S : Finset V} {i : V} (hi : i ∈ S) :
    (∑ j ∈ S, D i j) + (∑ j ∈ S, D j i) = S.card - 1 := by
  rw [← sum_add_distrib, ← add_sum_erase S _ hi, diag h, zero_add, zero_add]
  rw [sum_const_nat (m := 1), Nat.mul_one, card_erase_of_mem hi]
  intro j hj
  exact (h i j).trans (if_neg (Ne.symm (mem_erase.mp hj).1))

theorem invariant (h : Tournament D) {S : Finset V} (hs : S.card % 2 = 1) (i : V) :
    score (invert D S) i % 2 = score D i % 2 := by
  by_cases hi : i ∈ S
  · have inside : (∑ j ∈ S, invert D S i j) = ∑ j ∈ S, D j i :=
      sum_congr rfl fun j hj => if_pos ⟨hi, hj⟩
    have outside : (∑ j ∈ Sᶜ, invert D S i j) = ∑ j ∈ Sᶜ, D i j :=
      sum_congr rfl fun j hj => if_neg (fun a => (mem_compl.mp hj) a.2)
    unfold score
    rw [← sum_add_sum_compl S (invert D S i), ← sum_add_sum_compl S (D i), inside, outside]
    have := degrees h hi
    omega
  · simp [score, invert, hi]

theorem preserved {E : Graph} (h : Tournament D) (r : Reach D 3 E) :
    Tournament E ∧ ∀ i, score E i % 2 = score D i % 2 := by
  induction r with
  | start => exact ⟨h, fun _ => rfl⟩
  | @step E S _ hs ih =>
    exact ⟨inverted ih.1 S, fun i =>
      (invariant ih.1 (S := S) (by rw [hs]) i).trans (ih.2 i)⟩

theorem boundary_eq (h : Tournament D) (S : Finset V) :
    boundary D S = S.card * (6 - S.card) := by
  unfold boundary cut
  rw [compl_compl, sum_comm (s := Sᶜ) (t := S), ← sum_add_distrib]
  apply sum_const_nat
  intro i hi
  rw [← sum_add_distrib, sum_const_nat (m := 1), Nat.mul_one, card_compl, Fintype.card_fin]
  intro j hj
  have ne : i ≠ j := fun e => (mem_compl.mp hj) (e ▸ hi)
  exact (h i j).trans (if_neg ne)

theorem no_tight (h : Tournament D) (S : Finset V) (hs : Proper S) :
    5 ≤ boundary D S := by
  rw [boundary_eq h]
  unfold Proper at hs
  have cases : S.card = 1 ∨ S.card = 2 ∨ S.card = 3 ∨ S.card = 4 ∨ S.card = 5 := by omega
  rcases cases with e | e | e | e | e <;> rw [e] <;> decide

theorem total (h : Tournament D) : (∑ i, score D i) = 15 := by
  have eq : (∑ i, score D i) + (∑ i, score D i) = 6 * 5 := by
    unfold score
    conv_lhs => rhs; rw [sum_comm]
    rw [← sum_add_distrib]
    have aux : (univ : Finset V).card = 6 := by decide
    rw [sum_const_nat (m := 5), aux]
    intro i _
    rw [degrees h (mem_univ i), aux]
  omega

theorem singleton_cut (h : Tournament D) (i : V) :
    cut D {i} = score D i := by
  unfold cut score
  rw [sum_singleton, ← sum_add_sum_compl {i} (D i), sum_singleton, diag h, zero_add]

theorem bounds (h : Tournament D) (hs : ArcStrong D 2) (i : V) :
    2 ≤ score D i ∧ score D i ≤ 3 := by
  have hc := hs {i} (by simp [Proper])
  have hb := boundary_eq h {i}
  unfold boundary at hb
  rw [card_singleton, singleton_cut h] at hb
  rw [singleton_cut h] at hc
  omega

/-- Vertex 5 beats the cyclic tournament on vertices 0 through 4. -/
def witness : Graph := fun i j =>
  if i = j then 0 else if i = 5 then 1 else if j = 5 then 0
  else if (j.val + 5 - i.val) % 5 ≤ 2 then 1 else 0

theorem witness_tournament : Tournament witness := by
  unfold Tournament
  decide

theorem initial : ∀ i, score witness i = if i = 5 then 5 else 2 := by
  decide

theorem impossible {E : Graph} (r : Reach witness 3 E) : ¬ ArcStrong E 2 := by
  intro hs
  obtain ⟨ht, hp⟩ := preserved witness_tournament r
  have forced : ∀ i, score E i = if i = 5 then 3 else 2 := by
    intro i
    have b := bounds ht hs i
    have a := hp i
    rw [initial] at a
    by_cases e : i = 5
    · rw [if_pos e] at a ⊢
      omega
    · rw [if_neg e] at a ⊢
      omega
  have eq := total ht
  rw [sum_congr rfl (fun i _ => forced i)] at eq
  have n : (∑ i : V, if i = 5 then 3 else 2 : ℕ) = 13 := by decide
  omega

theorem question17 :
    ∃ (p k : ℕ) (G : Graph), 3 ≤ p ∧ 1 ≤ k ∧ p + 2 ≤ Fintype.card V ∧
      Tournament G ∧ EdgeConnected G (2*k) ∧ (∀ E, Reach G p E → ¬ ArcStrong E k) ∧
      (p % 2 = 0 ∨ ¬ Obstruction G k) := by
  refine ⟨3, 2, witness, by decide, by decide, by decide, witness_tournament,
    ?_, fun _ r => impossible r, Or.inr ?_⟩
  · intro S hs
    have := no_tight witness_tournament S hs
    omega
  · rintro ⟨P, X, ⟨A, ha⟩, _, _, _, tight, _⟩
    obtain ⟨hs, he⟩ := tight A ha
    have := no_tight witness_tournament A hs
    omega

#print axioms invariant
#print axioms no_tight
#print axioms impossible
#print axioms question17

end TripleInversions
