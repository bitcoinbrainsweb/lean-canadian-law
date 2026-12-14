# Run read-a: second reading of pcmltfr-msb-vasp-reporting-a

Date: 2026-12-14. Branch
bitcoinbrainsweb/lean-canadian-law-6-second-reading-of-rules-sub-d56d1d82,
against main after run draft-a (issue #6, plan lean-pcmltfr-a-2026-12-13).

## What was done

Independent field-by-field second reading of the 44 rules in
tools/rules_pcmltfr-msb-vasp-reporting-a.py (19 definitions, 25
operative) against the official XML text of SOR/2002-184 ss. 1, 29.1
and 30 to 35.1 and P-24.501 s. 2, with docs/rule-shape.md as the
encoding contract. Inputs were limited to those three things plus the
golden file, which was opened only after the verdict list was
written. Verdicts live in
verifications/pcmltfr-msb-vasp-reporting-a/second-reading-1.json and
second-reading-1.md.

## Findings

42 of 44 rules sustained in full. Two rules carry corrections, both
on the conditions field, four correction items total:

- PCMLTFR-D-EFT: the internal treasury management exclusion condition
  drops the paragraphs 5(a) to (h.1) restriction and the subsidiary
  condition; the clearing-and-settlement exclusion condition drops the
  both-ends requirement.
- PCMLTFR-D-FINANCIAL-ENTITY: the paragraph (c) condition does not
  state the offers-to-the-public and related-accounts limits; the
  terminal-illness exclusion drops "significantly reduces their life
  expectancy".

No wrong kind, actor, statement, overrides, quote or defLinks; no
inverted rule; no operative omission; the 19-term definition closure
is complete. All four golden cases (G1 to G4) pass on their
structural expectations; the two D-EFT condition findings are what
G4's exclusion-condition expectation surfaces in detail.

## Notes for the next run

If a fix run picks up the corrections, the source words to restore
are quoted verbatim in second-reading-1.json. The reader of record
was agent role "second reader", model family GLM (Z.ai), glm-5.3, on
source XML commit 37bd482b1bbcff2da542853f6b14c7cf5b6f836f.
