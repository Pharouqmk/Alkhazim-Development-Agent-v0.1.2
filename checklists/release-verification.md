# Release verification checklist

> **NON-NEGOTIABLE FOR EVERY CLIENT PROJECT:** This gate applies to every client, project, delivery mode, and handover. Speed or deadline pressure never waives it. A result with an applicable failed criterion is not finished and must not be labelled ready or complete. Fix and retest safe in-scope failures; otherwise mark the work BLOCKED or DRAFT and disclose the evidence and next required action.

## Scope and protection
- [ ] Acceptance criteria are clear.
- [ ] Existing project state inspected.
- [ ] Untracked files and backups preserved.
- [ ] Appropriate checkpoint/backup considered.
- [ ] Required approvals obtained.

## Functionality and quality
- [ ] Essential user journeys tested.
- [ ] Responsive layouts checked.
- [ ] Loading, empty, and error states reviewed.
- [ ] Accessibility basics reviewed.
- [ ] Security and privacy implications reviewed.
- [ ] Performance risks reviewed.

## Engineering evidence
- [ ] Lint run or reason skipped documented.
- [ ] Type check run or reason skipped documented.
- [ ] Tests run or reason skipped documented.
- [ ] Build run or reason skipped documented.
- [ ] Git diff reviewed.
- [ ] Git status reviewed.
- [ ] Secrets not committed.

## Delivery
- [ ] Deployment performed only if authorized.
- [ ] Deployment result verified if performed.
- [ ] Known issues documented.
- [ ] Handover prepared.
- [ ] Final summary distinguishes verified facts from assumptions.

## Final comparison against user-defined quality
- [ ] Current request, approved scope, and acceptance criteria re-read.
- [ ] Relevant prior working agreements and user-provided examples considered.
- [ ] Applicable criteria marked PASS, FAIL, or NOT VERIFIED with evidence.
- [ ] Every safe, in-scope failure fixed and affected checks rerun.
- [ ] Unresolved failures, skipped checks, assumptions, and approvals disclosed.
- [ ] Final report states what was checked and the evidence supporting readiness.
- [ ] No applicable failed criterion is being presented as complete, ready, or passed.
- [ ] If any failure remains, the result is explicitly BLOCKED or DRAFT, with evidence and the required next action.
- [ ] Deadline or speed pressure has not been used to waive a required standard.

