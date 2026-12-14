# Run read-a (attempt 3): second reading of pcmltfr-msb-vasp-reporting-a

Date: 2026-12-14. Branch
bitcoinbrainsweb/lean-canadian-law-6-second-reading-of-rules-sub-d56d1d82,
against main after run draft-a (issue #6, plan lean-pcmltfr-a-2026-12-13).
Attempt 3 is issue #11: an independent check failed the attempt-2
reading on one remaining point, and this attempt fixes exactly that
one by re-reading the source text itself. All counts below are as
derived by the scripts pasted in second-reading-1.md.

## What was done

Independent field-by-field second reading of the rules in
tools/rules_pcmltfr-msb-vasp-reporting-a.py (19 definitions, 25
operative) against the official XML text of SOR/2002-184 ss. 1, 29.1
and 30 to 35.1 and P-24.501 s. 2, with docs/rule-shape.md as the
encoding contract. Inputs were limited to those three things, plus
the attempt-2 verdict files (updated in place), plus the golden file,
which was opened only after the updated verdict list was written.
Verdicts live in
verifications/pcmltfr-msb-vasp-reporting-a/second-reading-1.json and
second-reading-1.md.

## Findings

41 of 44 rules sustained in full. Three rules carry corrections,
eight correction items total:

- PCMLTFR-D-EFT (conditions, from attempt 1, re-verified): the
  internal treasury management exclusion condition drops the
  paragraphs 5(a) to (h.1) restriction and the subsidiary condition;
  the clearing-and-settlement exclusion condition drops the
  both-ends requirement.
- PCMLTFR-D-FINANCIAL-ENTITY (conditions, four items): the paragraph
  (c) condition does not state the offers-to-the-public and
  related-accounts limits; the terminal-illness exclusion drops
  "significantly reduces their life expectancy"; the exclusion (ii)
  condition drops "made by the insurer to the policy holder"; new in
  attempt 3, the exclusion (iii) condition drops "that are made to
  them by the insurer". The last is load-bearing for the same reason
  as exclusion (ii): paragraph (c) also covers entities that are life
  insurance brokers or agents, which are not the insurer. Attempt 2's
  note sustaining exclusion (iii) is withdrawn.
- PCMLTFR-D-VIRTUAL-CURRENCY (from attempt 2): the paragraph (b)
  condition drops "enables a person or entity to have access"; the
  defLinks field is empty although the definition uses "person or
  entity", which every other definition rule in the block links.

No wrong kind, actor, statement, overrides or quote; no inverted
rule; no operative omission; the definition closure is complete. All
four golden cases (G1 to G4) pass on their structural expectations;
the attempt-3 change touches no golden-case subject.

## Notes for the next run

If a fix run picks up the corrections, the source words to restore
are quoted verbatim in second-reading-1.json. The reader of record
was agent role "second reader", model family GLM (Z.ai), glm-5.3, on
source XML commit 37bd482b1bbcff2da542853f6b14c7cf5b6f836f (cloned
fresh 2026-12-14, same commit as attempts 1 and 2). Attempt 3 pushed
to the same branch as attempts 1 and 2 (PR #7), which updates that
pull request rather than opening a new one.
