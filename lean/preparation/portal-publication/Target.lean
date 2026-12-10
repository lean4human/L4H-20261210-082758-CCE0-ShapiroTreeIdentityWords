import Mathlib

def ShapiroTreeWords.edgeSwap {n : ℕ} : Sym2 (Fin n) → Equiv.Perm (Fin n) :=
  Sym2.lift ⟨Equiv.swap, Equiv.swap_comm⟩

def ShapiroTreeWords.crossing {n : ℕ} (e f : Fin n × Fin n) : Prop :=
  (e.1 < f.1 ∧ f.1 < e.2 ∧ e.2 < f.2) ∨
    (f.1 < e.1 ∧ e.1 < f.2 ∧ f.2 < e.2)

open scoped Classical

def ShapiroTreeWords.noncrossingDoubleOccurrence {n : ℕ}
    (w : List (Sym2 (Fin n))) : Prop :=
  (∀ a : Sym2 (Fin n), a ∈ w → w.count a = 2) ∧
    ∀ i j k l : Fin w.length,
      w[i] = w[j] → w[k] = w[l] → w[i] ≠ w[k] →
        ¬ ShapiroTreeWords.crossing (i, j) (k, l)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (T : SimpleGraph (Fin n)) (w : List (Sym2 (Fin n))),
    T.IsTree →
    (∀ a : Sym2 (Fin n), a ∈ w → a ∈ T.edgeFinset) →
    w.length = 2 * T.edgeFinset.card →
    (∀ a : Sym2 (Fin n), a ∈ T.edgeFinset → a ∈ w) →
      ((w.map ShapiroTreeWords.edgeSwap).prod = 1 ↔
        (∀ a : Sym2 (Fin n), a ∈ T.edgeFinset → w.count a = 2) ∧
          ∀ x : Fin n, ShapiroTreeWords.noncrossingDoubleOccurrence
            (w.filter fun a => x ∈ a))
