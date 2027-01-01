# V1 — Fixed heights of at least eleven

[Read the 17-page paper](Paper/GridGrowth.pdf) · [TeX](Paper/GridGrowth.tex) · [Research modules](project/) · [Compressed certificates](Certificates.sha256) · [Reproduction](REPRODUCE.md)

Theorems 1–3 here correspond to [Theorems 2–4 of the integrated paper](../V2/Grid.pdf). The repository provides all 2,766 project modules. The 294 external witnesses are in **two separate Release assets**. Follow the [installation instructions](REPRODUCE.md) before running Prepare.py.

Assign each cell of a labelled rectangular grid a value in $\{0,1,2\}$. Each cell and its orthogonal neighbours must sum to at least two. Let $G_m(n)$ be the minimum total weight on an $m$ by $n$ grid. Write $A_m(n,j)$ for the number of feasible assignments of weight $G_m(n)+j$.

For each fixed integer $m\ge 11$ and each fixed integer $j\ge 0$,

$$
\lim_{n\to\infty} A_m(n,j)^{1/n}=\rho=(3+2\sqrt{2})^{1/5}.
$$

At $j=0$ this gives the high-strip part of the all-height classification in V2.

For $m\ge 14$ and $n\ge 470$, or with the dimensions exchanged,

$$
G_m(n)=\left\lfloor\frac{2mn+2m+2n}{5}\right\rfloor-\mathbf{1}_{m\equiv n\equiv 4\pmod{5}}.
$$

For fixed $m\ge 14$ and fixed $j\ge 0$, there are positive constants $c,C$ and an integer $k$ such that eventually

$$
c n^j\rho^n\le A_m(n,j)\le C n^k\rho^n.
$$

The upper exponent is not asserted to equal $j$.


## Reading the formal statements

The three files below are exact copies from the archived project. They depend on additional modules. Read them in order to follow the passage from labelled boards to the final statements.

| Source | What to check |
| --- | --- |
| [MemoGridDefinition.lean](project/MemoGridDefinition.lean) | Columns come first in `Filling`. The zero extension handles the boundary. The predicate `best` compares a filling with every feasible competitor. The lemma `count_eq` connects `number m n j` to `A m j n`. |
| [AllHeights.lean](project/AllHeights.lean) | Theorem 2 follows from `grid_roots`, with heights 15, 16 and 17 handled separately. The eventual bound in Theorem 4 uses `grid_count_bounds`. The threshold 302062 suffices for that eventual argument. |
| [CompleteGrid.lean](project/CompleteGrid.lean) | Theorem 3 uses the sharper threshold 470 in `grid_weight`, then transposition in `grid_weight_both`. The explicit part of Theorem 4 uses `grid_lower`. The three `labelled_*` results return to the original board definitions. |

## Archived verification

The archived Lean 4.33.1 run finished on 1 January 2027 after resuming from validated checkpoints. It covered 2,766 research modules and used 294 external certificates. Upstream dependencies were precompiled. The V2 computations at heights 1–10 and the later matrix and moment arguments fall outside this run.

- [Final PASS record](Evidence/PASS.txt) identifies the input manifest and reports the replay of CompleteGrid.
- [Declaration list](Evidence/declarations.txt) and [compiler output](Evidence/CompleteGrid.txt) give ten axiom reports. Each lists only `propext`, `Classical.choice` and `Quot.sound`. The transcript contains eight printed types. The other two declarations, `grid_weight` and `grid_binomial`, are stated in CompleteGrid.lean.
- [Module index](Evidence/Modules.csv) lists each module, its archived source digest and direct imports. Start at the last row, CompleteGrid, and follow the imports back to earlier rows. External library imports can fall outside the index.

Run `python -B CheckEvidence.py` in this directory with Python 3.12 to check internal consistency. The [script](CheckEvidence.py) checks local dependency order, all research source hashes and three entry-point import lists, the ten axiom reports and the PASS record. It cannot establish proof correctness or authenticate the archive independently. For independent verification use [Prepare.py](Prepare.py) and the [source build instructions](REPRODUCE.md). The public wrapper has not been replayed end to end. The [V2 supplement](../V2/README.md) gives separate numerical checks.
