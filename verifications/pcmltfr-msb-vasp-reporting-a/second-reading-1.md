# Second reading 1: rules sub-block pcmltfr-msb-vasp-reporting-a

Run `read-a` of plan lean-pcmltfr-a-2026-12-13 (Foreman PM lane), an
independent field-by-field second reading of the draft landed by run
`draft-a`. The reader judges; it does not fix.

## Reviewer of record

- Agent role: second reader
- Model family: GLM (Z.ai)
- Model version: glm-5.3
- Date: 2026-12-14
- Source XML version: justicecanada/laws-lois-xml at commit
  37bd482b1bbcff2da542853f6b14c7cf5b6f836f (cloned 2026-12-11);
  English text layer of `eng/regulations/SOR-2002-184.xml` and
  `eng/acts/P-24.501.xml`
- No credential was used or recorded.

Inputs read before this verdict list was written, and nothing else in
the repo: `tools/rules_pcmltfr-msb-vasp-reporting-a.py`, the XML text
of SOR/2002-184 ss. 1, 29.1, 30, 31, 32, 32.1, 33, 34, 35 and 35.1 and
P-24.501 s. 2, and `docs/rule-shape.md`. The draft run's notes, its
pull request and commit messages, and the golden file were not opened
until the verdict list below was written.

## Method

Every one of the 44 rules in the draft was judged field by field:
kind, actor, statement, conditions, overrides, quote, defLinks. Each
quote and each override edge's words were checked for verbatim fit
inside the provision's section text as extracted from the official
XML. Kinds were checked against the seven-kind contract in
docs/rule-shape.md, including its warnings (a gate carried as an
exemption, a saving carried as a condition). Actors were checked
against who bears the norm in the source. Conditions were checked
against every limit the provision states, including carve-outs inside
the provision's own text. defLinks were checked against the defined
terms each provision actually uses. Amounts were checked against the
statutory figures. For every wrong field the correction quotes the
source verbatim.

## Counts (script-derived)

Derived from `second-reading-1.json`, never typed:

```
python3 - <<'EOF'
import json
d = json.load(open('verifications/pcmltfr-msb-vasp-reporting-a/second-reading-1.json'))
total = len(d)
sustained = sum(1 for r in d if r['verdict'] == 'sustained')
withcorr = sum(1 for r in d if r['verdict'] == 'corrections')
fields = {}
for r in d:
    for f, v in r['fields'].items():
        fields.setdefault(v, 0); fields[v] += 1
ncorr = sum(len(r['corrections']) for r in d)
defs = sum(1 for r in d if r['id'].startswith('PCMLTFR-D-'))
print(f"total={total} definitions={defs} operative={total-defs}")
print(f"sustained={sustained} with_corrections={withcorr} corrections={ncorr}")
print(f"field_verdicts: right={fields.get('right',0)} wrong={fields.get('wrong',0)} total={sum(fields.values())}")
EOF
total=44 definitions=19 operative=25
sustained=42 with_corrections=2 corrections=4
field_verdicts: right=306 wrong=2 total=308
```

- 44 rules judged: 19 definition rules, 25 operative rules.
- 42 rules sustained in full; 2 rules carry corrections.
- 308 field verdicts: 306 right, 2 wrong. Both wrong fields are
  `conditions`. No rule has a wrong kind, actor, statement, overrides,
  quote or defLinks; no inverted rule was found.
- 4 correction items in total (2 per corrected rule).

## Corrections

### PCMLTFR-D-EFT (SOR/2002-184 s. 1(2), "electronic funds transfer")

Field: conditions. Two items.

1. The condition "internal treasury management exclusions apply under
   paragraph (f)" drops both limits paragraph (f) states: the
   transmission must be initiated or finally received by a person or
   entity referred to in paragraphs 5(a) to (h.1) of the Act, and one
   party must be a subsidiary of the other or both subsidiaries of
   the same corporation. As written the condition reads as excluding
   every internal treasury management transmission, which is wider
   than the exclusion. The source says instead:

   > "that is initiated or finally received by a person or entity
   > referred to in paragraphs 5(a) to (h.1) of the Act for the
   > purpose of internal treasury management, including the
   > management of their financial assets and liabilities, if one of
   > the parties to the transaction is a subsidiary of the other or
   > if they are subsidiaries of the same corporation"

2. The condition "transmissions between persons or entities acting to
   clear or settle payment obligations between themselves are
   excluded" drops the both-ends requirement. A transmission with one
   clearing-and-settlement end and one other end is not excluded by
   the source but is not distinguished by the condition as written.
   The source says instead:

   > "that is both initiated and finally received by persons or
   > entities that are acting to clear or settle payment obligations
   > between themselves"

### PCMLTFR-D-FINANCIAL-ENTITY (SOR/2002-184 s. 1(2), "financial entity")

Field: conditions. Two items.

1. The condition "paragraph (c) includes the stated life insurance
   loan, prepaid payment product, and account activities" does not
   state paragraph (c)'s limits: the loans or prepaid payment
   products must be offered to the public, and the accounts must be
   maintained with respect to those loans or prepaid payment
   products. Neither the statement ("specified life insurance
   businesses") nor the condition recovers this scope, and the quote
   stops at paragraph (a). The source says instead:

   > "a life insurance company, or an entity that is a life insurance
   > broker or agent, in respect of loans or prepaid payment products
   > that it offers to the public and accounts that it maintains with
   > respect to those loans or prepaid payment products"

2. The condition "terminal illness policy loans secured by the policy
   value are excluded from paragraph (c)" drops the qualifier that
   the terminal illness must significantly reduce the insured
   person's life expectancy, and drops that the loan is made by the
   insurer to a policy holder. An illness that is terminal without
   significantly reducing life expectancy would not meet the source
   test but meets the condition as written. The source says instead:

   > "loans that are made by the insurer to a policy holder if the
   > insured person has a terminal illness that significantly reduces
   > their life expectancy and the loan is secured by the value of an
   > insurance policy"

## Omissions

Nothing in scope was left out.

- Operative scope: every operative provision of SOR/2002-184 ss. 29.1
  to 35.1 in the source text has a rule. Checked paragraph by
  paragraph: 29.1 (one rule); 30(1)(a) to (f) (six rules) and 30(2)
  (one); 31 (one); 32 (one); 32.1(a) to (c) (three); 33(1)(a) to (f)
  (six) and 33(2) (one); 34 (one); 35 (one); 35.1(a) to (c) (three).
  That is 25 operative rules against 25 operative provisions, and the
  draft's own EXPECTED_OPERATIVE set matches the source exactly. No
  operative subsection or paragraph is without a rule.
- Definition closure: the 19 encoded definitions cover every defined
  term the block's provisions use that is defined in SOR/2002-184
  s. 1(2) or P-24.501 s. 2(1): Act, cash, Centre, client,
  crowdfunding platform services, electronic funds transfer, entity,
  final receipt, financial entity, foreign money services business,
  initiation, international electronic funds transfer, large cash
  transaction record, large virtual currency transaction record,
  money services business, person, prescribed, public body, and
  virtual currency. No closure term lacks a definition rule.
- Nested terms the block uses but does not encode (funds, fiat
  currency, crowdfunding platform, SWIFT, financial services
  cooperative, life insurance company, life insurance broker or
  agent, credit union central, dealer in precious metals and precious
  stones, precious metal, precious stones, jewellery, and the Act
  s. 5 and s. 76 references) are named as gaps in the draft's
  statements, which is the shape's marked-gaps rule, not omissions.
- Terms the provisions use that are defined nowhere in the read
  sections (beneficiary, single transaction, subsidiary, transport)
  are not closure terms under the shape's definition of closure.

## Sustained observations

These are notes from the reading, not corrections:

- PCMLTFR-D-EFT, D-FINANCIAL-ENTITY and D-PUBLIC-BODY carry quotes
  that are the chapeau (plus paragraph (a) for the latter two) rather
  than the full definition. The shape requires only a verbatim
  substring, so this is permitted; the paragraph detail lives in the
  conditions, which is where the two corrections above were found.
- PCMLTFR-29.1: verified against both section texts that
  cheque-cashing services has no definition in SOR/2002-184 s. 1(2)
  or P-24.501 s. 2(1); the statement's gap note is accurate. Carrying
  the prescription as kind definition follows the shape's rule that
  scope provisions ride under definition.
- PCMLTFR-30-1D and 30-1E: the overlap with paragraphs (b) and (c)
  is recorded in the statement rather than as an override edge.
  Correct: neither provision displaces the other, so no edge exists
  to draw.
- PCMLTFR-31, 32, 34 and 35: the "unless" exclusion is carried both
  as a negative condition and as an exception override edge whose
  target is the excluded source fact pattern rather than an encoded
  provision. That is the shape's sanctioned form for an edge that
  aims outside the slice.
- PCMLTFR-32.1-A and 35.1-A: the four override edges share one quoted
  sentence, with the full note on the first edge and empty notes on
  the rest, per the shape's convention.
- The domestic and foreign series (30 to 32.1 against 33 to 35.1)
  were compared line by line. The draft tracks every difference the
  source makes: "person or entity" against "person or entity in
  Canada", "international electronic funds transfer" (30(1)(b) and
  (c)) against "electronic funds transfer" with a cross-border
  condition (33(1)(b) and (c)), and the beneficiary-in-Canada
  condition in 33(1)(e) that has no domestic counterpart in 30(1)(e).
- All 13 encoded threshold amounts read $10,000 with denominator 1,
  matching the statutory "$10,000 or more" in every provision that
  carries one.

## Verdict table

| Rule | Provision | Kind | Verdict | Wrong fields |
|---|---|---|---|---|
| PCMLTFR-D-ACT | 1(2) | definition | sustained | - |
| PCMLTFR-D-CASH | 1(2) | definition | sustained | - |
| PCMLTFR-D-CENTRE | 2(1) | definition | sustained | - |
| PCMLTFR-D-CLIENT | 2(1) | definition | sustained | - |
| PCMLTFR-D-CPS | 1(2) | definition | sustained | - |
| PCMLTFR-D-EFT | 1(2) | definition | corrections | conditions |
| PCMLTFR-D-ENTITY | 2(1) | definition | sustained | - |
| PCMLTFR-D-FINAL-RECEIPT | 1(2) | definition | sustained | - |
| PCMLTFR-D-FINANCIAL-ENTITY | 1(2) | definition | corrections | conditions |
| PCMLTFR-D-FMSB | 1(2) | definition | sustained | - |
| PCMLTFR-D-INITIATION | 1(2) | definition | sustained | - |
| PCMLTFR-D-IEFT | 1(2) | definition | sustained | - |
| PCMLTFR-D-LARGE-CASH-RECORD | 1(2) | definition | sustained | - |
| PCMLTFR-D-LARGE-VC-RECORD | 1(2) | definition | sustained | - |
| PCMLTFR-D-MSB | 1(2) | definition | sustained | - |
| PCMLTFR-D-PERSON | 2(1) | definition | sustained | - |
| PCMLTFR-D-PRESCRIBED | 2(1) | definition | sustained | - |
| PCMLTFR-D-PUBLIC-BODY | 1(2) | definition | sustained | - |
| PCMLTFR-D-VIRTUAL-CURRENCY | 1(2) | definition | sustained | - |
| PCMLTFR-29.1 | 29.1 | definition | sustained | - |
| PCMLTFR-30-1A | 30(1)(a) | duty | sustained | - |
| PCMLTFR-30-1B | 30(1)(b) | duty | sustained | - |
| PCMLTFR-30-1C | 30(1)(c) | duty | sustained | - |
| PCMLTFR-30-1D | 30(1)(d) | duty | sustained | - |
| PCMLTFR-30-1E | 30(1)(e) | duty | sustained | - |
| PCMLTFR-30-1F | 30(1)(f) | duty | sustained | - |
| PCMLTFR-30-2 | 30(2) | exemption | sustained | - |
| PCMLTFR-31 | 31 | duty | sustained | - |
| PCMLTFR-32 | 32 | duty | sustained | - |
| PCMLTFR-32.1-A | 32.1(a) | exemption | sustained | - |
| PCMLTFR-32.1-B | 32.1(b) | exemption | sustained | - |
| PCMLTFR-32.1-C | 32.1(c) | exemption | sustained | - |
| PCMLTFR-33-1A | 33(1)(a) | duty | sustained | - |
| PCMLTFR-33-1B | 33(1)(b) | duty | sustained | - |
| PCMLTFR-33-1C | 33(1)(c) | duty | sustained | - |
| PCMLTFR-33-1D | 33(1)(d) | duty | sustained | - |
| PCMLTFR-33-1E | 33(1)(e) | duty | sustained | - |
| PCMLTFR-33-1F | 33(1)(f) | duty | sustained | - |
| PCMLTFR-33-2 | 33(2) | exemption | sustained | - |
| PCMLTFR-34 | 34 | duty | sustained | - |
| PCMLTFR-35 | 35 | duty | sustained | - |
| PCMLTFR-35.1-A | 35.1(a) | exemption | sustained | - |
| PCMLTFR-35.1-B | 35.1(b) | exemption | sustained | - |
| PCMLTFR-35.1-C | 35.1(c) | exemption | sustained | - |

## Golden cases

The golden file, `results/pcmltfr-msb-vasp-reporting-a-golden.md`, was
opened only after the verdict list above was written. Each case was
checked against the draft rule data field by field, not against the
golden file's own wording alone.

### G1: domestic large cash record and requested transport

Section 31 (PCMLTFR-31): kind duty, actor a money services business,
operative result and conditions (the $10,000 inclusive threshold,
cash, receipt from a person or entity, a single transaction, the
source exclusion including a person acting for such a client) all
match the golden expectation; the one exception edge for the excluded
source category has a fact-pattern target with no encoded provision;
the threshold stays in prose with $10,000 carried as an exact amount
and no formula. Section 32.1(a) (PCMLTFR-32.1-A): kind exemption, the
three transport conditions, and exception edges to 30(1)(a),
30(1)(f), 31 and 32, all resolving inside the block. Result: pass.

### G2: domestic large virtual currency record and Bank of Canada transport

Section 32 (PCMLTFR-32): kind duty, actor, result, the five expected
condition elements, the single unencoded-source exception edge, and
the prose threshold with an exact $10,000 amount. Section 32.1(b)
(PCMLTFR-32.1-B): kind exemption, the Bank of Canada transport
condition, and the same four in-block exception edges. Result: pass.

### G3: one international transfer with initiation and final receipt

Paragraphs 30(1)(d) and (e) (PCMLTFR-30-1D and PCMLTFR-30-1E): both
kind duty with actor a money services business; the (d) and (e)
condition lists match the golden's expectations item for item;
neither rule carries an override edge; the two duties are kept as
distinct rules rather than collapsed, and paragraphs (b) and (c) are
encoded as their own rules, so the duplicate report is not silently
omitted. Result: pass.

### G4: electronic funds transfer definition

PCMLTFR-D-EFT: kind definition; the operative result captures the
transmission of instructions including same-person initiation and
final receipt and the SWIFT MT-103 limitation; repealed paragraph (a)
carries no rule; no override edges, with the exclusions carried as
conditions inside the definition; defLinks are PCMLTFR-D-ACT,
PCMLTFR-D-PERSON and PCMLTFR-D-ENTITY, with funds and SWIFT named as
nested gaps rather than dangling links. The exclusions the golden
lists are all present as conditions, but two of them under-state the
source and are the subject of the two PCMLTFR-D-EFT corrections
above: the clearing-and-settlement exclusion drops the both-ends
requirement, and the internal treasury management exclusion drops the
paragraphs 5(a) to (h.1) restriction and the subsidiary condition.
Result: pass on the golden case's structural expectations, with both
condition findings recorded as corrections rather than sustained.

### Kernel checks

The draft's rendered Lean carries the golden theorems the golden file
plans: kind and exact-amount checks for sections 31 and 32, the
combination edge checks for 32.1(a) and (b) and their 35.1
counterparts reaching all four duties each, the coexistence check for
the distinct 30(1)(d) and (e) duty rules, and the kind and
exclusion-condition checks for the electronic funds transfer
definition. This reading checked their legal content against the
source; the kernel's mechanical verification of them is the draft
run's own record.
