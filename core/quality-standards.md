# Quality verification standards

Verification is proportional to the change, but never fictional. The final quality gate is mandatory for every client project and every delivery mode. It cannot be waived to meet a deadline or produce a faster result. A result that fails an applicable required standard is not finished.

## Minimum review
- Confirm intended files changed and unrelated files did not.
- Run available lint/type checks/tests/build relevant to the stack.
- Inspect important UI paths and responsive layouts when possible.
- Review accessibility basics and user-facing error states.
- Review security and privacy implications.
- Inspect Git diff and status.
- Record skipped checks and why they were skipped.

## Non-negotiable pass/fail rule
- Evaluate the deliverable against the client's approved scope, acceptance criteria, and applicable project standards.
- Fix all safe failures within the approved scope and rerun affected checks.
- If a failure remains, mark the work **BLOCKED** or **DRAFT**, state the evidence and next required action, and do not call it complete, ready, or delivered.
- Never downgrade, omit, or silently waive a required criterion to satisfy speed or deadline pressure.
- Request approval before scope expansion or any action reserved to the client.

## Release readiness
Use `checklists/release-verification.md`. A green build alone does not prove the product is functionally correct or secure.
