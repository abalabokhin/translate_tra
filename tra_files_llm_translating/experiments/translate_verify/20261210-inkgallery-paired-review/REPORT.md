# InkGallery paired Sol translation and audit

This pilot tests the effect of high-effort translation and high-effort auditing on a fixed sample from InkGallery v1.5. Production prompts used the existing scene-context CSVs, actors, item-statistics references, and reviewed dictionary. The pilot supplied the known Building of Six and Haer’Dalis nickname translations in the glossary of the affected scene for every arm.

The seven difficult groups came from the November comparison. The five ordinary groups were selected by a fixed seed from the English CSVs. They include two connected dialogue groups, one BAF response, one complete item group, and one spell message. The same groups ran three times. Each trial produced a fresh low-effort and high-effort translation using `gpt-6.2-sol`. The high-effort reviewer received the exact low-effort draft for that trial and returned complete replacements with a reason for each. The runner validates each proposed pair before applying it.

## Result

All 108 requests completed and passed structural validation. The nine export sets covered 75 distinct strings each. The round trip preserved their male and female values and sound metadata. The first sandboxed launch failed before submitting a request. The successful preflight is included in the 108 calls.

The assistant judged both Russian variants against the 23 criteria, using deduplicated pairs from the TRA exports without the arm labels in the review sheet. The table counts one result per checked entry per repeat. Thirteen criteria were in difficult groups and ten were in ordinary groups.

| Pipeline | Passed | Difficult | Ordinary | Fixed vs. low | New errors vs. low | Summed request time |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Sol low | 62/69 | 33/39 | 29/30 | — | — | 525 s |
| Sol high | 67/69 | 38/39 | 29/30 | 6 | 1 | 988 s |
| Sol low + Sol high audit | 66/69 | 36/39 | 30/30 | 4 | 0 | 1,403 s |

The audit fixed the blade condition in two repeats, the rendering of *newcomers* as out-of-town visitors in one, and the English thousands separator in the 3,500-gold fee in one. It missed all three instances of the awkward traveling-verdict wording. Sol high improved that line in two repeats. In one ordinary scene, it introduced `ради его жизни`, pointing to another person's life where the English gives the attacking warlord's motive. [Judgments](paired/judgments.tsv) · [Per-repeat scores](paired/score_by_reference.csv)

The audit applied 57 changes across 225 translated entry pairs. Twenty-eight touched entries covered by the rubric, with four changing a fail to a pass. Some changes improved details outside the rubric, including a scene that promises taking part in a battle where the draft offered to see it. The rubric measured zero new audit errors on its checked entries. It covers 23 of the 75 entries, has one evaluator, and uses material from a mod already studied during development. No sampled English entry used a `PRO_` tag.

For this sample, one-pass Sol high led by one check using 30% less summed request time than the low-plus-audit pipeline. The two-stage pipeline used 1,271,597 input and 57,743 output tokens in total. Sol high used 632,343 input and 43,297 output tokens. These are CLI usage counts and sums across concurrent requests. The difference in quality is small. Sol high is the candidate to carry forward to a held-out mod, with low effort as the baseline and the known audit misses included in future reviewer tests.

## Reproduce or inspect

Run these commands from this directory.

```sh
python3 -B review.py paired
python3 -B run.py --output new-run --plan
python3 -B run.py --output new-run
```

The first command regenerates the summaries from saved responses. The second freezes a new plan offline. The third uses the signed-in Codex CLI and schedules up to 108 live requests.

- [Rubric](rubric.tsv) records the 23 criteria. [Blind review](paired/blind_review.csv) lists unique English and Russian variant pairs reread from the exported TRA, with provenance in a separate [mapping](paired/review_provenance.json).
- [Frozen inputs](paired/fixtures.json) include the exact prompts, schemas, metadata, and source rows. The request directories retain payloads, responses, usage, candidates, and audit reasons. The nine partial TRA exports retain the English source for entries outside the sample.
- [Request status](paired/request_status.json) and [usage](paired/usage.json) cover transport, structural validation, timing, and tokens. [Scores by reference](paired/score_by_reference.csv) tie outcomes to repeated trials.
