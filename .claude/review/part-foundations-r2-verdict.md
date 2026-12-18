# Verdict: part Foundations, round 2 (re-review of foundations-C1 to C5)

VERDICT: APPROVED

Text judged: working tree of `review-round2`. md5: index `224e71ce`, 00 `f79bf9ef`, 01 `c40e5cd4`, 02 `1729dbd9`,
02b `d7c169ab`, 05b `c7f9bf90`, 90 `a81fb588`. Against the files the part review judged, only `05b:400-402` and
`index:63-72` differ.

PREVIOUS IDS
- foundations-C1 -- OPEN (H, owner 04c; correctly carried as Owed, does not block this part) -- `04c:2182-2186` still attributes to @sec-heterosis an exclusivity ("the only process considered there") that `05b:2869-2878` does not state and denies for the generator of @sec-alphasimr (`04c:420-423`).
- foundations-C2 -- OPEN (H, owner 90; correctly carried as Owed, does not block this part) -- `90:623` still calls $ID$ "a constant with fully inbred parents"; `05b:556-564` says the gap shrinks as the $p_kq_k$ shrink, and the quantity varies with the frequencies (recomputed below).
- foundations-C3 -- OPEN (M, owner 03; correctly carried as Owed, does not block this part) -- `03:379-381` unchanged against `05b:940-951`. The report rates it M, not H, and it stays M: the sentence fails for the between-against-within comparison, but admits a reading on the inbred mid-parent (divergence not associated with $d$ buys nothing in expectation).
- foundations-C4 -- CLOSED -- `05b:400-402` gives $\theta_{AB}$ to @sec-subdivided (`02:461-463`, `02:1411-1413`, `02:1495`) and to @sec-catalogue (`06:510-516`), $f_{AB}$ to the drift paragraph of @sec-ct-species at census weights (`02:695-700`), and $\bar f^{L}_{AB}$ to @sec-coancestry (`01:478`). All four match their targets, and the census-weighted quantity equals `theta_pools()` on the full factorial.
- foundations-C5 -- CLOSED -- `index:63-72` no longer says "engine of heterosis" or "derives that claim as an identity". What it now attributes to @sec-heterosis is what `05b:315-351` derives, with its conditions (flat dominance, inbred parents, complete factorial) and its comparator (inbred mid-parent): $GD_{BS}$ is one of two additive per-locus terms, the other is $GD_T$, which contains it, and a gain in the part is not thereby a gain in the sum. Dependents still hold: `05b:31-35`, `00:854-857`, chain item 1 of the preface, `00:254-256`.
- R1-C4 (M, 90) and R1-C7 (L, 03), round-1 part findings -- OPEN, Owed, not re-judged.
- 11c-D16 -- not re-judged; awaits the user's arbitration. Its text was not changed in this pass.

RULING ON THE OWED FINDINGS
- Ownership. In C1, C2 and C3 the sentence that has to change is in 04c, 90 and 03, all later than this part. The Foundations text each one contradicts is the correct side. No sentence of index, 00, 01, 02, 02b or 05b carries the withdrawn exclusivity, constancy or alignment condition.
- Record. `THREAD.md:430` (04c, H), `:434` (03, M) and `:444` (90, H) carry them with owner, locators and the contradicting lines. 03, 04c and 90 are pending in `STATUS-r2.md`, so each review receives its line as input.
- No block. The procedure gives a finding owned by a later chapter one disposition, an `Owed` line (step 3), and sends part fixes through steps 3-4 (step 6). "An open H finding rejects" is applied to the text under judgement, which these three do not falsify. The same ruling was made this round on later-owned H findings at chapter level: 02b-C5 (owner 90) and 05b-C8 (owner 04f), both still open (`90:556`, `90:610`; `04f:355-358`).
- The wording that points the other way. The continuity definition says an H "must be fixed before the chapter or part closes" without naming an owner, and the round-1 Metrics and prediction part fixed its later-owned H findings before closing. I read the definition as binding the unit that has to change. This is my reading of the procedure; arbitration of it belongs to the user.
- What stays binding. Neither severity is lowered. 04c cannot pass with C1 unfixed, 90 cannot pass with C2 unfixed, and the book cannot close with either line open. The non-reproducible founder draws of 04c played no part: they neither lower C1 nor discharge it.
- H findings still owed out of Foundations: foundations-C1 (04c), foundations-C2 (90), 02b-C5 (90), 05b-C8 (04f).

DISQUALIFYING FAILURES
None.

NON-DISQUALIFYING OBSERVATIONS
- foundations-M1 `index:64-65`, `:71-72` -- one bullet states the locus-wise condition twice ("enters expected heterosis through the loci with dominance"; "pays only where it coincides with dominance"), and the second "it" follows "the role of divergence", so its antecedent has to be inferred. Redundancy and clarity only. One observation, below the threshold of three.

WHAT WAS VERIFIED
- Extent of the change -- `diff` of the current files against scratch copies whose md5 equal those the part review judged (05b `3929635a`, index `abf45cf4`): two hunks, `05b:400-402` and `index:63-72`.
- C4 pointers -- read the targets listed above; `grep` for `f_{AB}` and `\theta_{AB}` over 00, 01, 02, 02b, 05b, 06, 90.
- C4 number -- `scratchpad/part-foundations/chk.R` (`pkgload::load_all` of the repository, `book_cfg` parsed from `book/_common.R`, seed 1): census mean of $\mathbf f^L$ over the 25 x 25 between-pool block 0.6383104000, `theta_pools()` $\theta_{AB}$ 0.6383104000, `all.equal` TRUE; $\theta_A$, $\theta_B$ agree likewise (0.704666, 0.706342). A random set of 40 hybrids (seed 2) gives $\theta_{AB}$ = 0.637862, so the census-weight qualifier is not vacuous.
- C5 identity -- same script: shared 0.328093 = $GD_T$; divergence 0.033597 = $GD_{BS}$; sum 0.361690 = $1-\theta_{AB}$; $GD_T = GD_{BI}+GD_{BS}$ (`stopifnot`; $GD_{BI}$ 0.294496, $GD_{WI}$ -4e-16).
- "Pays only where it coincides with dominance", read locus-wise -- same script, $d_k$ set to 0 on every other locus: those loci contribute 0 to the divergence term and to the total. It is not the alignment condition of C3. "Drifting the pools apart buys no expected heterosis" keeps its wording, was ruled at 05b iteration 2 and is not reopened; the sentence before it now names the inbred mid-parent.
- "Engine" wording -- `grep` over `book/*.qmd`: no hit left in index or the part chapters; `04g:699` and `90:126` remain, both Owed.
- Part chapters free of the three claims -- `grep` over index, 00, 01, 02, 02b, 05b for the constancy of ID, "only process", "worth anything", "has to be true" and "need ... alignment": no hit.
- C1 -- read `04c:2140-2200`, `04c:410-430` ($d_k = \delta_k|a_k|$), `05b:2860-2884`; `grep` finds "only process" in 04c only.
- C2 -- read `90:623`, `05b:540-600`; `R/13_dominance.R:119` says the gap shrinks; script, $d$ seed 4, $2\sum d_kp_kq_k$ at $F=1$: pool A 288.29, pool B 291.27, pool A pushed toward fixation 121.62.
- C3 -- read `03:370-390`, `05b:905-975`; script: $\sum d_ky_k^2$ = 65.89; $\tfrac m2\bar d\,\overline{y^2}$ = 32.72 against a covariance term of 0.22.
- Owed record -- read `THREAD.md:427-456`; read the chapter verdicts `02b-response/r2/it1-verdict.md` and `05b-heterosis-dominance/r2/it1-verdict.md` for their non-blocking lines.
- Download -- `book/downloads/05b-heterosis-dominance.R:465` carries the new 05b sentence.

NOT VERIFIED
- Rendered `docs/` and `book/_freeze/` after the two edits -- no render was run (part batch pending); `@sec-ct-species` checked as a label (`02:656`), not as a resolved link. Publication, not a content criterion; non-decisive.
