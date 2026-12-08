# Conveyor Belt Inspection Demonstration — Local Controls

This directory is the project-local implementation boundary for the Conveyor Belt Surface Inspection Reuse Demonstration.

## Mandatory workflow

READ -> PLAN -> EDIT -> VERIFY -> TEST -> REVIEW -> REPORT

## Scope

- Use the shared `skills/intelligent-inspection-workflow/SKILL.md` and `skills/simulink-engineering-workflow/SKILL.md` unchanged.
- Use the reusable `extensions/intelligent-inspection/core` read-only.
- Keep conveyor terminology, source mapping, thresholds, fixtures, and project configuration in this directory.
- Use deterministic synthetic RGB frames embedded in tests. No external dataset or download is authorized.
- The conventional detector is the only operational detector for this demonstration.
- Prediction context, if exercised, must be explicitly labeled `DEMONSTRATION_CONTEXT`; it is not observed conveyor data.
- Outputs are advisory only. No actuator, production-line, machine-control, mission, flight, approval-command, or safety-command endpoint is permitted.

## Verification controls

- Record the shared workflow and reusable-core hashes before and after implementation.
- Do not claim MATLAB/Simulink execution until a local MATLAB run produces evidence.
- Independent review must be performed by a different named reviewer from the implementer.
- Any requirement or scope change requires a new recorded project decision before implementation.

## Local ownership

Project Owner / Approval Authority: Nouran Ismail
Systems Engineer / MBD Architect: Nouran Ismail
Developer: Nouran Ismail
Independent V&V: TBD — must be a different named reviewer
