# Lean 4 Formalization of `C_49a > 1571689857342118635 / 10^18`

This repository provides a complete, self-contained Lean `4.36.0` + Mathlib `v4.36.0` formalization of the strict lower bound

$$C_{49} > \frac{1571689857342118635}{10^{18}} = 1.571689857342118635$$

for the Erdos-Szemeredi 3-sunflower-free capacity (Constant `49a` of [`teorth/optimizationproblems`](https://teorth.github.io/optimizationproblems/constants/49a.html)), certifying the 31-state, 15-bit automaton and 24-digit integer Collatz-Wielandt Perron sub-eigenvector of `[Tir2026-49a-v3]`.

## Main Theorem

In [Challenge.lean](Challenge.lean) and [Solution.lean](Solution.lean):

```lean
theorem C49aSunflower.c49a_sunflower_lower_bound :
    recordBound < sunflowerCapacity ∧
    ∀ᶠ n : ℕ in Filter.atTop, recordBound ^ n < (maxSunflowerFree n : ℝ)
```

where `recordBound = (1571689857342118635 : ℝ) / (10 ^ 18 : ℝ)`, `maxSunflowerFree n` is the maximum cardinality of a 3-sunflower-free family of subsets of `Fin n`, and `sunflowerCapacity = Filter.limsup (fun n => (maxSunflowerFree n : ℝ) ^ ((n : ℝ)⁻¹)) Filter.atTop`.

## Verification

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib: `v4.36.0`
- `Solution.lean` does not import `Challenge.lean`.
- Zero `sorry`, zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only.
- All 128 automaton compatibility and injectivity shards (`C49a/Check0.lean` through `C49a/Check15.lean`), plus the Perron step (`perron_step_ok`), base-case cover (`cover3_ok`), and rate inequality (`rate_ineq_ok`), are checked directly by Lean's kernel via `decide +kernel`.

## Build

```bash
lake build Challenge Solution
```

## License and Attribution

Licensed under the MIT License ([LICENSE](LICENSE)). Builds on the MIT-licensed Lean `4.36.0` gluing, 15-bit trie, and walk-lemma framework of Felix Kamieth (`brainsandmolecules/sunflower-c49a`) and the Kirschenman-Du-Gupta-Arifuddin-Kamieth lineage; see [NOTICE.md](NOTICE.md) and [THIRD_PARTY_NOTICES-upstream.md](THIRD_PARTY_NOTICES-upstream.md).
