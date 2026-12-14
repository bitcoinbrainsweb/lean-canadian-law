# Draft A working record

Block: `pcmltfr-msb-vasp-reporting-a`
Statement hash: `stmt-96231549`
Run date: 2026-12-14

## Status

Work in progress. Setup passed and golden expectations are written. No rule data or rendered slice has been drafted.

## Completed

- Fetched `origin/main`; the checked out branch contains it.
- Verified Lake 5.0.0 with Lean 4.23.0, matching `lean-toolchain`.
- Read the required contributor method, rule shape, Design Plan v2, block sizing rules, core rule types, pilot checker, and CSFA repayment example.
- Fetched the official Justice Canada XML and built the parse cache.
- Built `CaLaw.Rules` successfully without building the full federal corpus.
- Read every in-scope operative provision and the relevant regulation and Act definitions.
- Counted 25 expected operative rules and 19 directly used defined terms, for 44 expected rules.
- Wrote four golden cases in `results/pcmltfr-msb-vasp-reporting-a-golden.md` before rule data.

## Direct definition closure, 19 terms

Regulation section 1(2): `Act`, `cash`, `crowdfunding platform services`, `electronic funds transfer`, `final receipt`, `financial entity`, `foreign money services business`, `initiation`, `international electronic funds transfer`, `large cash transaction record`, `large virtual currency transaction record`, `money services business`, `public body`, and `virtual currency`.

Act section 2(1): `Centre`, `client`, `entity`, `person`, and `prescribed`.

All 19 are to be encoded as definition rules. No directly used defined term is left unencoded.

## Named nested and external gaps

The definitions themselves use these regulation section 1 terms that are outside the 19 direct uses and remain unencoded: `crowdfunding platform`, `credit union central`, `dealer in precious metals and precious stones`, `fiat currency`, `financial services cooperative`, `funds`, `jewellery`, `life insurance broker or agent`, `life insurance company`, `precious metal`, `precious stones`, `prepaid payment product`, and `SWIFT`.

Act section 5(a) to (f), section 5(h) and (h.1), section 41, section 76, Schedules 1 to 4, the Currency Act, the Bank of Canada Act, and the Excise Tax Act hospital-authority designation are also unencoded targets. `cheque-cashing services` has no definition in regulation section 1 or Act section 2. `beneficiary`, `single transaction`, and `transport` likewise have no definition in those definition provisions.

The existing `Cond` type only covers taxpayer predicates and cannot express a reporting transaction threshold. Prose conditions remain marked debt. The $10,000 quantities will be exact `amounts`; no formulas will be invented.

## Next

1. Commit the golden expectations before adding any rule data.
2. Draft the checker, renderer, rule data, and verification notes.
3. Run the required checks, test proof, preflight, and open a pull request.
4. Leave the independent second reading to a separate run.
