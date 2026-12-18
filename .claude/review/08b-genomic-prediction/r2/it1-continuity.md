# 08b-genomic-prediction -- round 2, iteration 1, continuity (chapter mode)

Scope: `book/08b-genomic-prediction.qmd` (1286 lines) against the chapters before it in `_quarto.yml` order (00, 01, 02, 02b, 05b, 03, 04, 04b, 04c, 05, 06, 07, 08), the later chapters that cite it or that it cites (09, 04e, 04f, 04g, 11b, 12, 90, 92), `.claude/review/THREAD.md` (08b entry and every `Owed` line naming 08b) and the open part files (`part-introduction-r2.md`, `part-foundations-r2.md`, `part-simulation-r2.md`; no `part-metrics-and-prediction-r2*` exists). Read-only on the book. THREAD.md not touched.

Method note: line numbers are from the files as they stand now. Where THREAD.md quotes older line numbers, the current ones are given. Numbers recomputed where a finding rests on one.

## Findings

### H

**08b-C1 (H, number, check 3) -- the rank of the 289-record training matrix is quoted for the 375-record fit. Owner: this chapter.**
- `08b:1130-1133`: "With 375 records and 2000 markers little in the data seems to speak to $\pi$ specifically -- the training rows have only `r rank_train` independent dimensions (@eq-genpred-rank)". The inline value is `rank_train`, computed in the chunk `genpred-rank-train` (`08b:568-576`) on the **CV** training set: 289 hybrids with 8 lines held out per pool, asserted equal to $2(25-8)-1 = 33$.
- The BayesC$\pi$ fits (`08b:1107-1122`) and the $\pi$ sweep use `train`, the opening random 60% (375 hybrids, every one of the 50 lines present several times). For that set the bound of @eq-genpred-rank is $L - 2 = 48$, and it is attained: recomputed here at the book scale, `sum(eigen(G[train, train])$values > 1e-8)` = 48 (a random 375-hybrid draw from `ctx$G`).
- So the rendered sentence says 33 where the matching quantity is 48. The argument (few independent dimensions against 2000 markers) survives; the number does not, and the sentence ties it to "375 records". The same chapter has the right pair elsewhere (`08b:578`: 289 records, 33 dimensions).

### M

**08b-C2 (M, claim attributed to an earlier chapter, check 8/1) -- 08b:271 says @sec-why-not-g reads $\mathbf 1'\mathbf G\mathbf 1=0$ as "the reason $\mathbf G$ cannot measure diversity". Owner: this chapter. Open Owed (THREAD, 01 entry, "08b:270-271").**
- `08b:271-272`: "@eq-g-sum-zero ... is what @sec-why-not-g reads as the reason $\mathbf G$ cannot measure diversity."
- `01:17-26` and `01:270-284`: the split is "a convention ... not a property that $\mathbf G$ lacks"; "Restricting $\mathbf G$ to prediction is therefore this book's choice of lens ..., not a demonstrated incapacity of $\mathbf G$ to carry information about diversity"; over the candidate set the zero total follows from centring, on a subset the form measures drift, "in neither case is it a coancestry". The zero total is the reason the substitution returns nothing usable ($N_s$ diverges, `01:127-137`), not a proof that $\mathbf G$ cannot measure diversity.
- The prediction-side consequence 08b draws ($\mathbf G\mathbf 1=\mathbf 0$ forces singularity) is unaffected. Only the attribution needs rewording. Related, later chapter: `90:58` ("sum of all elements is exactly 0; unusable for diversity", with the $\mathbf G$ row "prediction only") is the stronger wording of the same thing (owner 90, L).

**08b-C3 (M, notation, check 1) -- $\mathbf g$ means a vector over individuals of one trait in 08b and "not over individuals, one entry per trait" in 90. Owner: 90 (later chapter), with one sentence in this chapter.**
- `08b:119-128`, `08b:243-244`: $\mathbf g = \mathbf Z\boldsymbol\beta$ is the true additive value of the $N$ hybrids (code `g <- ctx$traits[, 1]`), and "$\mathbf u$ and the simulation's $\mathbf g$ denote the same quantity" (`08b:241-243`). One quantity, two symbols, declared in the chapter.
- `90:606`, `90:625`: $\mathbf g$, $\hat{\mathbf g}$ = "vector of the traits' genetic values, one entry per trait (not over individuals); its predictor". The genomic prediction table (`90:367-410`) lists $\mathbf u$, $\hat{\mathbf u}$ and the accuracy $r$ as $\mathrm{cor}(\hat u, g)$ (`90:382`) but has no row for $g$; the only $g$ the appendix defines is the other one (and GCA $g^A_i$).
- 08b never says its $\mathbf g$ differs from the response chapter's. The reader who follows `90:382` to the response table lands on a different object.

**08b-C4 (M, notation, check 1) -- $\hat u$ / $u$ carry opposite roles in 90's two tables; still owed (THREAD 08b-C11 ii). Owner: 90.**
- `08b:241-247` states the difference in prose: $\mathbf u$ is the additive genetic value whose BLUP is $\hat{\mathbf u}$ (the truth being $g$); in @sec-choosing-error $u$ is the true index and $\hat u$ a simulated prediction.
- `90:294` ($u_i$ = multi-trait index of hybrid $i$), `90:305` (the simulated $\hat u$ of Finding 5) against `90:377` ($\mathbf u$, $\hat{\mathbf u}$ = breeding values; the BLUP of them). No "not the $u$ of ..." on either side. Not closed since the THREAD entry.
- The sentence at `08b:244-246` is also hard to parse ("same roles, different letters"): it equates 07's $u$ with 08b's $g$ and 08b's own $u$ with $g$ in the same breath, while `08b:1188-1190` says the two are different objects (one trait vs the three-trait index). One clause fixing which is which would remove the ambiguity.

**08b-C5 (M, promise made by a later chapter about this one, check 6) -- 09 promises a `traits` matrix and "what accuracy to expect". Owner: 09 (later chapter). Open Owed (THREAD, 09 entry, metrics-C14c).**
- `09:25-27`: "@sec-genomic-prediction shows how a real programme obtains a `traits` matrix to hand to `stage1_build()` and what accuracy to expect."
- 08b: the hand-off passes **one** column (`data.frame(trait1 = scale(predB))`, `08b:1154`), and the multi-trait fit is declared not run (`08b:1164-1169`, `1264-1267`). On accuracy it says the reverse of a forecast: "the CV0 of this chapter is not a forecast for a real programme" (`08b:1199-1201`), "which of the three schemes a programme faces is not in these data" (`08b:1195-1196`).
- 08b is consistent with its own limits; the sentence in 09 is what overpromises.

**08b-C6 (M, promise/completeness, check 6) -- 92 neither lists 08b's two cached CSVs nor the `genpred` regeneration target. Owner: 92 (later chapter); `CLAUDE.md` command list likewise.**
- `08b:949-957`: `regenerate.R genpred` reruns the sweeps and "writes `genomic_prediction_accuracy.csv` and `genomic_prediction_pi_sensitivity.csv` ... produced in this repository". `book/scripts/regenerate.R:15,142` has the target.
- `92:270-340` ("Read from cache"): no row for either file (the table names the mating, sparse and joint files, the cycles files, etc.). `92:357-364` (regeneration commands) has no `genpred` line. `92:254` (live-at-render row) does cover 08b's live chunks. The THREAD Owed said the files must not be listed as unreproducible; they are listed nowhere, which hides that this one cached chapter is reproducible, unlike its neighbours 04e/04f.

**08b-C7 (M, claim about an earlier chapter, check 3/6) -- 08b says 04e "attributes" the T0 gap to family structure; 04e calls it a candidate explanation, not tested. Owner: this chapter (soften), 04e is consistent with itself.**
- `08b:1197-1201`: "@sec-mating-genomic records grain-yield accuracies of 0.91, 0.85 and 0.77 ... against simulated T0 accuracies of 0.10 to 0.15 there, and attributes the gap to family structure that the simulated generator lacks".
- `04e:1185-1190` ("A candidate explanation, not tested by this sweep"), `04e:1242` ("Tension: a gap several times the published one; the cause is not tested here"), `04e:1591` ("a candidate reason ..., not a tested one"). The numbers match (checked against `book/data/mating_scenarios_summary.csv`: genomic T0 0.099-0.146 in the designs with at most 100 lines per pool; published 0.91/0.85/0.77 at `04e:1048`).

### L

**08b-C8 (L, scope words, check 6) -- "every later chapter" overstates. Owner: this chapter. Open Owed (THREAD 03 entry, 03-C6 follower).**
- `08b:26-28` ("the `stage1_build()` contract every later chapter consumes"), `08b:1164-1166` ("`ctx$index`, which every later chapter selects on"). 03:43-48 and 03:671-674 are careful about this; 04e, 04f, 04g (and 04d, 11) run their own pipelines and consume neither. Say "the chapters that read a `ctx`" or similar.

**08b-C9 (L, name, check 2) -- "candidate pool" for the hybrid set. Owner: this chapter. Open Owed (introduction-C5, 00-C13).**
- `08b:1146` ("the result is a candidate pool of 250 hybrids"). The book's term for the $N$ hybrids is "candidate set" (`00:332`, `341`, `449`); "pool" is a heterotic pool. 08b itself uses "the candidate set" at `08b:97-98`. Also open: `11b:368`, `12:171`.

**08b-C10 (L, opening, check 6) -- the opening says 08 gives no source for S4 values; 08 now points at 08b. Owner: this chapter.**
- `08b:13-15`: "nothing in it says where such values come from in a real programme". `08:860-862` (added after 00-C8): "@tbl-hp-stages assigns S4 to ... genomic prediction (@sec-genomic-prediction)". The claim should be that 08 takes the values as given and points here, not that nothing says. Also `08b:15-17` cites the stage table for "genomic prediction supplies the predicted values"; that sentence is the prose at `00:239-241`, the table (`00:234`) only lists the chapter.

**08b-C11 (L, definition/cross-reference, check 2) -- two ridge constructions for "making $\mathbf G$ invertible", not related. Owner: this chapter (one sentence); 90 row.**
- `08b:239-241`, `90:54`: $\mathbf G^*=w_G\mathbf G+(1-w_G)\mathbf I$, $w_G=0.95$ (a convex blend, rescales $\mathbf G$). `05:2150-2158` and `90:278` ($\varepsilon$): a ridge added to the diagonal ($0.01$ in @meuwissen2020), "before it can be inverted". Same purpose, different parametrisation ($0.95\,\mathbf G + 0.05\,\mathbf I \propto \mathbf G + 0.0526\,\mathbf I$), no pointer either way. 05's closing pointer (`05:2345`) already sends the reader to @sec-g-singular; 08b does not send him back to $\varepsilon$.

**08b-C12 (L, notation, check 1) -- symbols reused inside the chapter or against 90 without a "not". Owner: 90 rows, plus one clause in this chapter each.**
- $n_t$: number of training records in 08b (`08b:215`, code `n_t`) and 90's $\mathbf W$ row (`90:55`); number of traits in the response table (`90:608`, `90:630`). No cross-note in either.
- $k$: marker index in 08b ($p_k$, $\beta_k$, `08b:124-128`, `696-698`) and held-out lines per pool ($k$ = 4, 8, 12; `08b:595`, `600`, `610`) in the same chapter; also testers/locations/line-use in 90. $n$: training units in the Daetwyler form (`08b:583`) against hybrids selected (90). $p$: p-value (`08b:1031-1043`) against allele frequency $p_k$.
- $\beta$: 08b's marker effects act on the centred 0/1/2 dosage $\mathbf Z$ (`08b:120-128`, `687-690`); the response chapter's $\beta_k$ acts on $x_k\in\{0,\tfrac12,1\}$ (`02b:126`, `05b:166-169`: "$a_k=\beta_k/2$"). Same symbol, factor-2 scale, not noted in 90's genomic or response row (`90:378` against `90:618`).

**08b-C13 (L, assumption, check 8) -- the rank bound is quoted in 90 without the factorial condition. Owner: 90.**
- `90:65`: "$\mathrm{rank}(\mathbf G)\le L-2$ (@sec-g-singular)". `08b:298-300`: "a bound (a theorem under the stated factorial design)"; `08b:55-57` (complete factorial, inbred parents). For a subset of hybrids the relevant bound is that of the subset's incidence matrix, as `05:2241-2262` says for $\mathbf f$. The row should carry "complete factorial".

**08b-C14 (L, hand-off wording, check 8) -- the hand-off section understates what changes and cites the wrong table. Owner: this chapter.**
- `08b:1141-1148`: "The contract (@tbl-stage1-contract; ...) takes `X`, `ped` and `traits`". `tbl-stage1-contract` (`03:55-58`) is the table of what stage 1 **hands to** stage 2 (`X`, `f`, `hybrids`, `fL`), not the arguments of `stage1_build()`.
- The sentence "$N$ becomes 250" omits that the downstream `p0` (frozen base) and the null reference `gd_ref` are also re-anchored on the 250 candidates, and that `fL` is not passed (so no $\theta_A/\theta_B/\theta_{AB}$; `03:58`). Also, `09:696-711` runs `ocs_quadprog()` on `ctx$fL` and a line-level merit `line_merit`, not on a vector of GEBVs (`08b:1171-1175` describes the hybrid-level shape, which the signature `R/07_caballero_toro.R:199` allows).

**08b-C15 (L, forward dependence unmarked, check 7) -- later chapters used without the word "later". Owner: this chapter.**
- `08b:1171` (@sec-ocs, 09), `1197` (@sec-mating-genomic, 04e), `483-485` (@sec-sparse-validation, 04f), `1272` (@sec-cycles, 11b) are all later in the reading order. Only the @sec-case-study pointer is future-tense (`08b:24`). The rest do not need the targets to be understood, so L.

**08b-C16 (L, cross-reference missing, check 8) -- A5 not named for the marker-panel = causal-set assumption. Owner: this chapter.**
- `08b:57-60` states "every causal locus is genotyped ... no linkage disequilibrium" as the chapter's own declaration; `05:128-133`, `148-150` (A5: "the marker panel and the set of causal loci are the same set") and `04c:355-359`, `04d:1101-1104` use it by name. Same assumption, three citation styles; 08b should cite @sec-genomic-era (A5) once.

## Owed items naming 08b: status

| Owed item (THREAD) | Status at this iteration |
|---|---|
| -> 04e (08b-C5) kernels not fitted | settled in 04e (`04e:1032-1034`, `1639-1641`) |
| -> 11b, 12 (08b-C16) cross-link | settled both sides (`11b:180-182`, `12:477`) |
| -> 10 (08b-C4) `10:45` | settled (no citation of 08b in 10 any more; `09:27` is the open sibling, 08b-C5) |
| -> 04d (08b-C13) marker-QTL gap | settled (`04d:1101-1104`) |
| -> 90, 04f, 04e, 04g (08b-C19) $\sigma^2_u$ / $\sigma^2_G$ | settled (`90:554` maps $\sigma^2_G$ to $\sigma^2_u$) |
| -> 90 (08b-C11 ii) $\hat u$ row | **open**, 08b-C4 |
| -> 04f (check only) CV1 meaning | confirmed true (`04f:610-618`), no edit |
| -> 07 "same structure in real residuals" | settled (`07:808-815`, "in one simulation", not a formal test) |
| -> render batch (Typst widths, freeze, docs, downloads, `habier2011`) | not checkable without a render |
| cached files not in 92's unreproducible list | the reverse is true: not in 92 at all, 08b-C6 |
| candidate pool (introduction-C5) | **open**, 08b-C9 |
| `08b:270-271` attribution | **open**, 08b-C2 |
| "every later chapter" (03-C6 follower) | **open**, 08b-C8 |
| -> 09 (metrics-C14c) | **open**, 08b-C5 |

## Transitions and promises

- **Opening.** Says why 08b follows 08 (S4 taken as given, 00's stage table supplies genomic prediction; `08b:13-17`) and names the two gaps it answers (03's callout, 07's Finding 5; `08b:19-25`). True against `03:671-674`, `07:808-815`, `08:860-862`; the one stale clause is 08b-C10.
- **Promises received by 08b, kept.** 00:234, 240, 878 (S4 supplied by genomic prediction: yes, one trait); 01:719 (G used to predict traits: yes); 03:224, 671-673 (prediction error fitted, one trait on a candidate subset, hand-off at @sec-genpred-handoff: yes, matches `08b:1136-1169`); 05b:167, 1809, 2851 (marker effects estimated later; one additive effect per marker; SCA listed as not modelled: yes, `08b:184-189`, `1247-1253`); 02b:1233 (measures an accuracy of a different object: yes, correlation of a fitted GBLUP with one trait); 04c:355 (no marker-QTL gap modelled: yes); 05:2345 (@sec-g-singular: yes, and it cites @eq-era-rank rather than rederiving it); 04e:1033, 04f:419, 2099 (one additive GBLUP, no pool split, no SCA: yes); 07:808-815 (CV2 ~0.9, CV1 0.5-0.7, error correlation one simulation: matches `08b:1190-1193`, `1203-1234`); 11b:180-182, 12:477, 11c:78, 854, 11:496, 04d:481, 1041, 1101, 04g:293 (T2 = CV2): all match. Not kept: 09:25-27 (08b-C5).
- **Promises made by 08b, kept.** @sec-genpred-handoff (03's pointer); @sec-case-study repeating the caveat (`12:470-478`); 04f's second CV collision (`04f:610-618`) and 90's CV note (`90:412-417`) agree with `08b:477-488`; the numbers 0.91/0.85/0.77 and simulated T0 0.10-0.15 agree with 04e (08b-C7 is wording only). `08b:949-957` (`regenerate.R genpred` reproduces the CSVs) is true; 92 does not say so (08b-C6).
- **Assumptions across chapters (check 8).** Inbred parents, complete factorial, $\mathbf G$ centred on the hybrids' own frequencies: all stated once at `08b:55-64`, and consistent with `01:86-110` (centring on `ctx$p0`, which equals the hybrid frequencies over the whole set; asserted at `01:245-250`), `03:640` (rank of $\mathbf Z$ = $(n_A-1)+(n_B-1) = L-2$, the same bound), `05:2150-2158` (centring on the scored population's own frequencies is this book's construction), `05:2241-2262` (rank argument for $\mathbf f$, one dimension fewer saved for centring). `ctx$traits` is `scale(Z %*% B)` with independent $N(0,1)$ effects for trait 1 (`R/00_data.R:131-136`: first column of `chol(R)` is $(1,0,0)$), so the generative statement `08b:120-128` holds for `ctx$traits[, 1]`. The oligogenic arm and the CV schemes are restricted to this one population; stated at `08b:784-786`, `1254-1259`.
- **Part structure.** 08b follows 08 in "Metrics and prediction" and is the last chapter of the part; it depends on later chapters only for comparison (08b-C15). Nothing earlier depends on it except through pointers that say "later" or "will" (`05b:167`, `05b:1809`).

## Inbound `@sec-` count table

Per file, self-citations discarded, citations resolved to the file that owns the `{#sec-...}`; all 31 `.qmd` files in `book/` scanned (script run now); no broken `@sec-` target in the book.

| chapter | raw inbound | citing files |
|---|---|---|
| 00-hybrid-programme | 112 | 20 |
| 01-coancestry | 46 | 17 |
| 02-subdivided | 78 | 18 |
| 02b-response | 61 | 17 |
| 03-simulating-crosses | 50 | 21 |
| 04-population-sizing | 36 | 13 |
| 04b-backcross-introgression | 20 | 12 |
| 04c-alphasimr-pipeline | 36 | 13 |
| 04d-breeding-programme | 32 | 10 |
| 04e-mating-design | 96 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 05-genomic-era | 104 | 23 |
| 05b-heterosis-dominance | 128 | 22 |
| 06-metric-catalogue | 97 | 24 |
| 07-choosing-metrics | 104 | 21 |
| 08-pipeline-stages | 59 | 19 |
| **08b-genomic-prediction** | **44** | **20** |
| 09-optimal-contributions | 87 | 21 |
| 10-combinatorial-selection | 56 | 16 |
| 10b-advanced-selection | 57 | 15 |
| 11-plant-literature | 19 | 9 |
| 11b-diversity-across-cycles | 64 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 23 | 15 |
| 90-notation | 43 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |
| 99-references, index | 0 | 0 |

08b by section label (raw, from other files): `sec-genomic-prediction` 35 (00:234, 240, 878; 01:719; 02b:1233; 03:224, 671; 04c:355; 04d:481, 1041, 1101; 04e:1033, 1616, 1639; 04f:419, 1265, 2099; 04g:156, 293, 1505; 05b:167, 1809, 2851; 07:811; 08:862; 09:27; 11:496; 11b:180; 11c:78, 854; 12:477; 90:54, 394, 408; 92:237), `sec-hybrid-cv` 6 (04e:1034; 04f:610, 614, 615; 90:398, 414), `sec-g-singular` 2 (05:2345; 90:65), `sec-genpred-handoff` 1 (03:673), `sec-genpred-truth`, `-mme`, `-reliability`, `-bayes`, `-pi` 0 each. 08b is not an orphan (44 raw, 20 files, including every part up to the appendices). The count rose from the 25 raw of the THREAD entry because 04d, 04e, 04f, 04g, 11b, 11c, 11, 12, 05b and 03 now cite it more; 10:45 dropped out (settled). No `tbl-`/`fig-`/`eq-` of 08b is cited from another chapter except `eq-genpred-var-g` and `eq-genpred-identity` from 90 (`90:404`, `90:406`) -- a plain-text check only; this is by design.

08b outbound (self discarded): 00 (3 refs), 01 (4), 03 (5), 05 (1), 05b (4), 07 (3), 08 (2), 09 (1), 04e (1), 04f (1), 11b (1), 12 (1). All resolve.

## Summary

One H (08b-C1: `rank_train` = 33 quoted for the 375-record fit, true value 48), six M (C2-C7), nine L (C8-C16). The chapter is otherwise consistent with what the earlier chapters established (01's $\mathbf G$ and its zero total, 03's generator and its callout, 05's rank argument and A5, 05b's SCA/dominance scope, 07's Finding 5 as nominal accuracy, 08's S4), and with the later chapters that cite it, except where listed. The open Owed items that still name 08b are C2, C4, C5, C8, C9 and the render batch.
