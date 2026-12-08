# CR-CONVEYOR-001 Implementation Plan

**Status:** APPROVED FOR IMPLEMENTATION — Gate 2
**Project Owner:** Nouran Ismail
**Approval date:** 2026-09-30

## Objective

Demonstrate reuse of the approved intelligent-inspection workflow for a fixed-camera conveyor surface-inspection scenario without modifying the reusable core or shared workflow.

## Authorized change set

1. `examples/conveyor-belt-inspection-demo/**`
2. `tests/intelligent-inspection/test_conveyor_belt_reuse.m`
3. `extensions/intelligent-inspection/evidence/conveyor_belt_reuse_results.md`
4. `extensions/intelligent-inspection/evidence/conveyor_belt_reuse_hashes.txt`

No reusable-core, shared-skill, UAV, MissionSupervisor, or Temperature Control files are authorized for functional modification.

## Implementation sequence

1. Record baseline hashes for `skills/intelligent-inspection-workflow/SKILL.md`, `skills/simulink-engineering-workflow/SKILL.md`, and `extensions/intelligent-inspection/core/**`.
2. Implement the project-local source adapter and deterministic project configuration.
3. Generate deterministic RGB frames inside the test file; no external dataset or download.
4. Run generic quality validation; only `PASS` may proceed.
5. Run generic preprocessing and the Phase 6 conventional detector through its replaceable contract.
6. Extract generic numerical features.
7. Exercise advisory-only controlled recommendation behavior with no command endpoint.
8. Run negative cases for malformed source, rejected quality, and prohibited endpoint text.
9. Recompute hashes and inspect changed-path inventory.
10. Freeze the candidate for independent review.

## Acceptance criteria

- Valid synthetic frame maps to generic contracts.
- Malformed source is rejected with empty/controlled outputs.
- Quality PASS permits downstream processing; quality REJECT does not.
- Conventional detector is selected and produces a conforming DetectionResult.
- Phase 7 deep-learning detector is not invoked.
- No conveyor control or safety command endpoint exists.
- Shared skill and reusable core hashes are unchanged.
- No external dataset, training, or production-performance claim is made.
- MATLAB test evidence is recorded only after actual execution.

## Verification responsibility

Developer checks are performed by the implementer. Independent V&V must be completed by a different named reviewer before final acceptance.
