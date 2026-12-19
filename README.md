# PC-3462: Global Extremal Vacuum Black-Hole Exteriors and Radial Rigidity for Exotic Sasakian Fano-Bundle Horizons

> **Scope Clarification (Partial Result):** This submission is a **partial result** for PC-3462 covering the odd-dimensional ($D \ge 7$) compact Sasakian horizons of Kunduri–Lucietti Proposition 4.2 (with $h$ proportional to the contact form, transverse Kähler–Einstein metric, and constant $\omega$) realizing globally regular asymptotically locally AdS (or conical) exteriors with boundary $\mathbb{R} \times H$. It does **not** cover the $Y^{p,q}$-type deformations (Proposition 4.3), the lens-space bundles (Proposition 4.4), or the even-dimensional class (i), and therefore does not settle all of class (ii) or the full problem.

Partial affirmative resolution of **PC-3462** for the Kunduri–Lucietti Proposition 4.2 compact Sasakian horizon family ([OpenRSI Physics Commons](https://openrsi.foundation/openrsi-physics/#commons/p/PC-003462)) for the entire odd-dimensional ($D \ge 7$) compact Sasakian Fano-bundle horizon class with $\Lambda \le 0$, accompanied by a global causal/event-horizon verification and smooth radial uniqueness theorems.

## Scope and Prior-Art Qualifications (Explicit Disclosure)

- **Asymptotic Boundary Condition:** For $\Lambda < 0$, the constructed stationary extremal vacuum black-hole exterior is smoothly **asymptotically locally anti-de Sitter (AlAdS)** with spatial conformal boundary $\mathbb{R} \times H$ (and asymptotically conical at $\Lambda = 0$). This resolves the existential question as posted (which asks whether regular global stationary extremal vacuum exteriors realize *any* of the exotic Fano-bundle near-horizon geometries, consistent with Kunduri–Lucietti `arXiv:1306.2517`, §4.5.3). The stronger problem requiring **standard asymptotic flatness** or **global AdS with round spherical infinity** $S^{D-2}$ (as emphasized in Kunduri–Lucietti `arXiv:1002.4656`, footnote 2) remains open.
- **Transparent Prior-Art Attribution:** The local generalized Kerr/Myers–Perry metric ansatz on Kähler–Einstein bases has well-established predecessors in Gibbons–Lü–Page–Pope (`hep-th/0404008`, Appendix B), Kunduri–Lucietti–Reall (`hep-th/0606076`), Houri–Oota–Yasui (`arXiv:0805.0838`), and Oota–Yasui (`arXiv:0812.1623`), and our concrete $D=7$, $\Lambda = -6$, $H = S^3 \times S^2$ example is an exact neutral specialization of Bobev–David–Dimitrov–Hong (`arXiv:2509.02833`, §§4.1–4.2; explicit parameter map given in `PROOF.md` §6). No priority claim is made for the local metric ansatz. The primary original contributions here are:
  1. The **all-dimensional inverse theorem** (`PROOF.md` §§2–6) realizing every prescribed compact Sasakian extremal horizon in the stated Reeb class (including irregular/non-periodic Reeb flows without a smooth global orbit space) in every odd dimension $D \ge 7$;
  2. The **global causal & black-hole exterior proof** (`PROOF.md` §4–5), proving absence of closed timelike curves on $r > 1$, exact identification of the causal past of conformal infinity with $\{r > 1\}$, existence of Cauchy slices with timelike boundary, vanishing surface gravity, complete horizon generators, exact Gaussian null tensor match, and interior parallel-frame curvature divergence; and
  3. **Smooth radial uniqueness & independent-factor deformation rigidity** (`PROOF.md` §§7–8), proving uniqueness within radial classes allowing a free lapse and independent radial deformations of Kähler–Einstein product factors.

## Concrete Exotic Example (`PROOF.md` §6)

In $D = 7$ with $\operatorname{Ric}(g) = -6 g$ on the primitive circle bundle over $\mathbb{CP}^1 \times \mathbb{CP}^1$, the horizon has exotic topology $H = S^3 \times S^2$ with exact Gaussian null data $\gamma = q + 6\eta^2$, $h = 6\sqrt{10}\,\eta$, $F = 24$ and double horizon at $r = 1$. Product constructions supply explicit exotic examples in every odd dimension $D \ge 7$.

## Verification Artifacts

| File | Role |
|---|---|
| `PROOF.md` | Complete self-contained mathematical proof (§1–§8) |
| `PC3462.lean` | Lean 4.35.0 / Mathlib formalization of 9 reduced Einstein, horizon, rigidity, exterior positivity, and scalar barrier theorems; compiles with `-DwarningAsError=true` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| `verify_pc3462.py` | Self-contained offline Python script (standard library only) performing exact rational coordinate checks of all 49 Ricci components at 105 radii in $D=7$ and all 81 components at 129 radii in $D=9$ (with exact polynomial degree bounds 104 and 128) |
| `check_lean.sh` | Reproducible Lean 4.35.0 verification entrypoint |
| `outputs/verification_output.txt` | Captured verification outputs from Lean 4.35.0 and `verify_pc3462.py` |
| `trace/session_trace.jsonl` | Redacted 193-event sanitized chronological UTC session trajectory |
| `AI_TRAJECTORY.md` | Overview of the AI-assisted derivation and independent verification workflow |
| `SHA256SUMS.txt` | Cryptographic checksums of all package files |

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc3462.py
shasum -a 256 -c SHA256SUMS.txt
```

## License

Code is released under Apache-2.0 (`LICENSE`); mathematical text and data are made available under CC BY 4.0.
