# AO Autonomous Repair Fixture

This repository is a disposable, operator-controlled integration fixture for
the AO autonomous GitHub repair path. It contains one deterministic boundary
bug: a score equal to its threshold should be eligible, but the initial
implementation rejects equality.

Run the existing negative controls:

```sh
go test ./... -count=1
```

Reproduce the bounded bug:

```sh
scripts/reproduce.sh
```

The fixture is not a production component. It contains no credentials,
provider integration, deployment, release, or publication path.

`.ao/autonomous-repair-governance.json` explicitly classifies autonomous
repairs as external, fork-only, upstream-draft-only, and never-merge. Available
credentials or namespace ownership do not widen that policy.
