# 02-subdivided -- round 2 -- production editor (form pass)

Scope: `book/02-subdivided.qmd`, working tree of `review-round2`. The uncommitted content fixes from this round are kept. The book was not rendered and nothing was committed. `Rscript book/scripts/make_downloads.R` was re-run from the repo root, and `book/downloads/02-subdivided.R` was regenerated. The "Reproduce this chapter" footer is untouched.

## 1. Edits applied

### 5. Text: cross-references (positional pointers replaced by `@` references)

| Line | Before | After |
|---|---|---|
| 159 | "the sampling excess of the callout above" | "... of the callout of @sec-ct-notation" (the form the chapter uses everywhere else) |
| 232 | "which the simulation below reports" | "which the simulation of `alpha-baseline-check` reports" |
| 677 | "(@sec-hp-drift and the effective-size result below)" | "... result of @sec-ct-ne)" |
| 1005 | "corrected for sample size as above" | "... as in @sec-ct-example" |
| 1102 | "$f_{ij}$ built from population frequencies as above" | "... (@sec-ct-fij)" |
| 1407 | @tbl-keystone, $GD_{BS}$ row: "(end of this section)" | "(end of @sec-keystone)" |
| 1493 | "with $y = p_A - p_B$ as above" | "... as in @sec-ct-fstats" |

Three level-2 headings got labels so that these pointers have a target:
- 397 `{#sec-ct-fstats}`;
- 709 `{#sec-ct-example}`;
- 1140 `{#sec-ct-ne}`.

The section numbering does not change. No `.qmd` and no `docs/*.html` links to the old automatic anchors of these headings (grep).

### 5. Text: numbers

1014 and 1020: "(-15.2 %)" became "($-15.2$ %)", and "+0.67 %" became "$+0.67$ %" (twice). The signed percentages now use a typeset minus and plus, as every other signed percentage of the chapter already does ($-65.5$ %, $+9.6$ %).

### Verified, no edit needed

- **02-M24 (example-list defect) is fixed in the source.** I stripped the chunks, replaced the inline R with placeholders and parsed the chapter with `quarto pandoc -f markdown`, before and after my edits. The result has no `<ol>` of any class, 16 `<li>` (all four bullet lists intact), "candidate hybrids of @sec-notation" as a citation, and "the within-individual frequency that @sec-notation writes" as a citation. The published `docs/02-subdivided.html` is still the old render, so this has to be confirmed at the part render.
- **Every `@sec-`/`@eq-`/`@tbl-` target exists in `book/*.qmd`.**
- **Figures (1):** the chapter has none.
- **Tables (2):** all seven are labelled and captioned, and each is cited before it appears:
  - `tbl-mating-meter`, `tbl-gd-partition`, `tbl-toy-partition`, `tbl-ct-example-global`, `tbl-ct-loss` and `tbl-keystone-check` are chunks;
  - `tbl-keystone` is a pipe table.
  - Units are in the headers.
  - No chunk prints console output.
- **Equations (3):** all 14 display equations are labelled.
- **Callouts (4):** there are two warnings, two tips and one note. Each has a title and matches its function. There is no `callout-caution` and there are no footnotes.
- **Headings:** all are in sentence case.
- **Acronyms:** GD is defined at 52. No other acronym is used in the prose ("QP" appears only in code comments).
- **Citations:** there is no hand-typed "(Author, Year)" in the prose.

## 2. Findings passed on

- **02-E1** (writer / continuity; notation): `book/90-notation.qmd` has no entry for several symbols of this chapter. They are:
  - $S_W^2$ (02:1169);
  - $F_{IS}$ and $F_{IT}$ as defined symbols (02:399), and $\tilde F$;
  - $F_{ST}^{\,0}$ (02:828);
  - $p_{b,k}$ (02:119);
  - $f_{i\cdot}$ (02:381);
  - the removal weights $w_i$ (02:386). 90:425 uses $w_i$ for something else.
  - $\tilde H_o$ (02:415);
  - $d_{ll'}$ and $s_l$ (02:349);
  - $P$ (02:824).

  Separately, the $F_i$ row of 90:186 reads "against a base with all alleles distinct". This contradicts 02:182-186: "it is not measured against a base ... not an inbreeding coefficient relative to a pedigree base". It belongs with the 90 items already owed to continuity in it1/it3.
- **02-E2** (writer): 02:1135 and 02:1355 use $\lambda$ with two meanings:
  - 1135: the OCS Lagrangian penalty;
  - 1355: the Toro & Caballero within/between weight in $\lambda(1 - \tilde f) + \bar D$.

  Each is defined where it is used, and 90 keeps the two apart, but within one chapter the reader meets both with no warning. Suggestion: at 1355, add "(not the OCS penalty $\lambda$ of @sec-ct-oc)".
- **02-E3** (writer): 02:1017. The breed codes SELR and SEWP are not expanded, while FRBA (1012) and DESH (1368) are. The expansions have to come from @caballero2002, Table 4, footnote, which I did not consult.
- **02-E4** (writer, low): 02:975-976, "(the other differences are listed in the next paragraph)" is a positional pointer. The target paragraph ("Two limits on this result", 989) is inside @sec-ct-removal and has no label of its own. Rewording or keeping it is left to the writer.
- **02-E5** (programmer, informational): 02:1203. A code comment in an echoed chunk carries a hand-typed citation, "Falconer & Mackay (1996), unverified". The prose cites @falconer1996 correctly (1287). No action is required; it was not edited, because it is chunk code.

## 3. Orphaned figure files

None. The chapter has no figure chunks, no chunk label was added or renamed, and `docs/02-subdivided_files/` does not exist. Editing the qmd invalidates `book/_freeze/02-subdivided/`, so the chapter will re-execute at the next render (both `html.json` and `typ.json`).
