# Network Security Final Review Guides

This directory contains two source-bound review guides assembled from the study material supplied for the course. The public covers, instructions, metrics, headers, and captions are written in English. Technical questions, answer choices, command literals, addresses, and source figures remain tied to the supplied data.

## Guide inventory

| Guide | Coverage | Source package | Final artifact |
|---|---:|---|---|
| Primary | 97 questions, 417 choices, 131 answer references | `primary/main.typ`, `primary/config.typ`, and `primary/quiz_data.json` | `primary/Network-Security-Final-Review-Guide.pdf` |
| Supplemental | 230 questions, 979 choices, 323 answer rows, and 31 figures | `supplemental/main.typ`, `supplemental/config.typ`, `supplemental/quiz_data.json`, and `supplemental/assets/` | `supplemental/Network-Security-Supplemental-Review-Guide.pdf` |

The QA JSON files record the reconciled source counts and the original local-build checks. The repository verification script performs a fresh PDF and artifact audit for the public build.

## Build either guide

Requirements: Typst 0.15 or newer and typstyle 0.15 or newer.

    cd final-review/primary
    typstyle --check main.typ config.typ
    typst compile --root . main.typ Network-Security-Final-Review-Guide.pdf

For the supplemental guide, use `final-review/supplemental` and the supplemental PDF filename.

## Study method

1. Attempt each question without displaying the marked answer.
2. Record uncertain topics by module, protocol, and Cisco IOS command family.
3. Reproduce configuration questions in Packet Tracer or a disposable lab topology.
4. Review the marked answer and explain why each distractor is incorrect.
5. Repeat only the missed items, then complete a timed mixed set.

These guides are revision aids, not authoritative Cisco documentation or permission to reuse assessment content contrary to course rules.
