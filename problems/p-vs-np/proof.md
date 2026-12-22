# Proof Exposition — P vs NP (Open)

**Problem (Cook, 1971; Levin, 1973):** Does $\mathrm{P} = \mathrm{NP}$?

## 1. Complete Proof of the Cook–Levin Collapse Principle (Verified in Lean 4)

**Theorem:** If $\mathrm{P}$ is closed under polynomial-time many-one reductions ($\le_p$) and contains any $\mathrm{NP}$-complete language $L$, then $\mathrm{P} = \mathrm{NP}$.

*Proof.* We already have $\mathrm{P} \subseteq \mathrm{NP}$. Conversely, let $A \in \mathrm{NP}$. Because $L$ is $\mathrm{NP}$-hard, $A \le_p L$. Because $L \in \mathrm{P}$ and $\mathrm{P}$ is closed under $\le_p$, we conclude $A \in \mathrm{P}$. Thus $\mathrm{NP} \subseteq \mathrm{P}$, so $\mathrm{P} = \mathrm{NP}$. $\blacksquare$

## 2. The Three Formal Barriers

Any valid proof resolving $\mathrm{P}$ vs $\mathrm{NP}$ must overcome:
1. **Relativization (Baker–Gill–Solovay, 1975):** Oracles $A, B$ exist with $\mathrm{P}^A = \mathrm{NP}^A$ and $\mathrm{P}^B \neq \mathrm{NP}^B$.
2. **Natural Proofs (Razborov–Rudich, 1994):** Under standard cryptographic assumptions, constructive large circuit-complexity properties cannot separate $\mathrm{P}$ from $\mathrm{NP}$.
3. **Algebrization (Aaronson–Wigderson, 2008):** Arithmetization techniques alone cannot resolve $\mathrm{P}$ vs $\mathrm{NP}$.
