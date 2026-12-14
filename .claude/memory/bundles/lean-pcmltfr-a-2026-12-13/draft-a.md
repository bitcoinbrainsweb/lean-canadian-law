# Draft A working record

Block: `pcmltfr-msb-vasp-reporting-a`
Statement hash: `stmt-96231549`
Run date: 2026-12-14

## Status

Work in progress. No rule data or rendered slice has been drafted.

## Completed

- Fetched `origin/main`; the checked out branch contains it.
- Verified Lake 5.0.0 with Lean 4.23.0, matching `lean-toolchain`.
- Read the required contributor method, rule shape, Design Plan v2, block sizing rules, core rule types, pilot checker, and CSFA repayment example.

## Next

1. Fetch the official Justice Canada XML and build the parse cache.
2. Build `CaLaw.Rules`, not the full federal corpus.
3. Read the in-scope provisions and count their definition closure.
4. Write and commit the golden expectations before adding any rule data.
5. Draft the checker, renderer, rule data, and verification notes.
6. Run the required checks, test proof, preflight, and open a pull request.
