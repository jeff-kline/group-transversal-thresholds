# How much of a group table can we delete?

Internal research draft, 28 December 2026. [Read the manuscript](output/pdf/thresholds-and-packings.pdf) · [Proof review](REVIEW.md) · [Prior work](PRIORITY.md) · [Portable sources](output/thresholds-and-packings-source.zip)

## Read this first

Select equally many rows, columns and symbols in a group multiplication table. Can you choose one cell in each selected row and column so that the selected symbols occur once each? Summing the group equations in the abelianization gives a necessary condition. The problem is to decide when that condition is enough, for the worst possible choices of all three lists.

For example, in addition modulo an even number, the leading threshold is three quarters. Keep more than that by a fixed margin and compatible lists work at sufficiently large order, even after small local cell bans. Below it, choose too many even inputs and too many odd outputs. Even the best pairing runs out of odd inputs. The proof explains how to fix the sums without destroying this obstruction.

* Pages 1–4 give the two thresholds, the arithmetic example and comparison with earlier work.
* Pages 5–13 contain the subgroup argument, rank coupling and local exchanges. The table results are Theorems 1–3.
* Pages 14–21 give a general theorem on packing disjoint perfect matchings in linear hypergraphs. Theorem 12 requires the four explicit hypotheses in Section 8.
* Pages 21–22 illustrate the result without separate row and column sets. Theorem 14 gives a sharp three-quarter density for partition into lines in binary projective space and an arithmetic threshold for abelian groups of order coprime to six.
* Pages 22–24 give scope, remaining problems and references. The [open extensions](checks/parking.md) are not part of the claims.

The result answers the asymptotic deletion questions for nontrivial sizes. It makes no claim to the exact integer window or any new Hadamard order. This is one paper. The parent folder's manuscript is an earlier version. No publication, deposit or external expert review is represented here.

## Rebuild and inspect

Unpack the portable source and run `sh typeset.sh` with a TeX distribution providing pdfLaTeX and the packages in the preamble. That rebuild uses only the included TeX files and needs neither network access nor Python. Date and PDF metadata can affect the digest.

For the in-place workflow, run `sh build.sh` from this folder, using the verification project's own virtual environment, its [dependency manifest](../../requirements.txt), TeX and Poppler. The script builds the PDF in three passes, checks text extraction and prepares page images and contact sheets in `tmp/pdfs/`. Run `sh checks/run.sh` to regenerate the finite check outputs and compare against stored logs. The [file hashes](FINAL.sha256) describe the delivered version before a rebuild.
