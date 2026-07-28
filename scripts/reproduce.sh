#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
regression="$root/eligibility_regression_test.go"
trap 'rm -f "$regression"' EXIT
cp "$root/testdata/equality_regression_test.go.txt" "$regression"

if output="$(cd "$root" && go test ./... 2>&1)"; then
  printf '%s\n' "$output"
  printf '%s\n' "fixture bug was not reproduced" >&2
  exit 1
fi
printf '%s\n' "$output"
case "$output" in
  *"score equal to threshold must be eligible"*)
    printf '%s\n' "fixture_bug_reproduced=true"
    ;;
  *)
    printf '%s\n' "fixture failed for an unexpected reason" >&2
    exit 1
    ;;
esac
