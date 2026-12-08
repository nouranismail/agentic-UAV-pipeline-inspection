# CR-CONVEYOR-001 Test Plan

| Test ID | Objective | Expected result |
|---|---|---|
| CONV-TST-001 | Valid deterministic RGB source mapping | Generic `InspectionData`/`InspectionMetadata` accepted |
| CONV-TST-002 | Malformed/missing source context | Controlled rejected status and empty contract output |
| CONV-TST-003 | Quality gate | PASS proceeds; REJECT produces no processed output |
| CONV-TST-004 | Phase 6 conventional detector | Conforming detection result or controlled no-detection/low-confidence status |
| CONV-TST-005 | Generic feature extraction | Catalog-v1 feature set is produced from `DetectionResult` |
| CONV-TST-006 | Advisory boundary | Recommendation remains advisory and requires valid approval for forwarding eligibility |
| CONV-TST-007 | No command endpoint | Project-local source/configuration contain no prohibited operational endpoint |
| CONV-TST-008 | Reuse isolation | Shared skill and reusable-core hashes remain unchanged |
| CONV-TST-009 | Repeatability | Same synthetic fixture and configuration produce deterministic results |

## Test data

All image inputs are generated deterministically in `test_conveyor_belt_reuse.m`. No external dataset, download, network, training, or performance evaluation is authorized.

## Execution rule

The test file is a developer verification artifact. Results are `PENDING` until MATLAB executes the test in the project environment. A different named reviewer must independently reproduce the frozen candidate before final acceptance.
