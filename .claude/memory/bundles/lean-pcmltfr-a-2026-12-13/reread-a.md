# reread-a working notes

- Run: reread-a of plan lean-pcmltfr-a-2026-12-13, re-judging the rules fix-a changed and the corrections fix-a marked not sustained.
- Scope derived by script from the exported rule JSON at f3a1952 vs the fix-a head e5a298e: six rules changed (PCMLTFR-D-EFT, D-FINANCIAL-ENTITY, D-LARGE-CASH-RECORD, D-LARGE-VC-RECORD, D-PUBLIC-BODY, D-VIRTUAL-CURRENCY), none added or removed.
- fixes-1.md marks no correction not sustained (both "Not sustained" sections read "None"), so no upheld or reinstated verdict exists to give.
- Source: SOR/2002-184 s. 1(2) English XML, justicecanada/laws-lois-xml at 37bd482b1bbcff2da542853f6b14c7cf5b6f836f, same commit as reading 1.
- Every changed rule re-read field by field, every condition compared word by word to its source paragraph or subparagraph. All six corrections sustained; 54 conditions judged; no new error found in the rewrite; no condition states a limit the source does not.
- Deliberate cross-check: the large virtual currency record's paragraph (e) exchange-rate requirement carries no if-applicable qualifier in the source, unlike the cash record's paragraph (f), and the condition correctly carries none.
- Generator re-run left the tree clean: the exported JSON and rendered Lean match the rule data judged.
- Verdict files: verifications/pcmltfr-msb-vasp-reporting-a/second-reading-2.json (6 entries, all sustained) and .md (counts script-derived).
