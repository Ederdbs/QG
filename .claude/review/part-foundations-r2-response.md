# Response to the part review, round 2: Foundations

Edits in `book/index.qmd` and `book/05b-heterosis-dominance.qmd` only. `make_downloads.R` was re-run from the repo root; by md5 over `book/*.qmd`, only those two chapters changed in this pass. Not rendered.

| ID | Status | Change |
|---|---|---|
| foundations-C4 (L) | fixed | `05b:398-402`. $\theta_{AB}$ is now said to be the symbol of @sec-subdivided (02:461-463, 02:1411-1413, 02:1494-1501) and of @sec-catalogue, and $f_{AB}$ that of 02's drift paragraph (@sec-ct-species, 02:696-700) at census weights. $\bar f^{L}_{AB}$ for @sec-coancestry is unchanged. On the full factorial of the teaching scale the census-weighted between-pool mean of $\mathbf f^L$ equals `theta_pools()` $\theta_{AB}$ (0.6383; scratch script, `all.equal`). |
| foundations-C5 (L) | fixed | `index:62-73`. "the engine of heterosis" and "derives that claim as an identity" are removed. The preface now says what 05b:315-345 derives: under flat dominance, inbred parents and the complete factorial, the between-pool part of gene diversity is one of the two additive terms of expected heterosis per locus over the inbred mid-parent, the other being total gene diversity, which already contains it (05b:347-351); a gain in that part is not thereby a gain in the sum. The two bounds ("only where it coincides with dominance", "buys no expected heterosis") keep their wording. The 11c-D16 clause is unchanged and is now at `index:150-153`. |
| foundations-C1 (H) | not in scope | Owner 04c, stays Owed. Not edited. |
| foundations-C2 (H) | not in scope | Owner 90, stays Owed. Not edited. |
| foundations-C3 (M) | not in scope | Owner 03, stays Owed. Not edited. |
