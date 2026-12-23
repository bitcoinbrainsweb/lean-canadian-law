#!/usr/bin/env bash
# The merge gate of the bitcoinbrainsweb/lean-canadian-law fork on Narwhal.
#
# Run by brainframedashboard deploy/bf-glm/narwhal_gate.py from a clean worktree of the head, as
# the unprivileged bf-gate user, with no secret in the environment. The Lean toolchain comes from
# narwhal-gate-deps.sh (root-owned ELAN_HOME, read-only here); this script never installs one.
# Network: only tools/fetch-source.sh reaches out (a shallow fetch of the pinned Justice Canada
# commit from github.com). The library has no lake packages, so lake build needs none.
#
# Steps: fetch the pinned source, parse it, the committed-file checks, then for every
# tools/rules_pcmltfr-*.py: rerun it and require the tree to be unchanged, lake build its
# CaLaw.Rules.Pcmltfr* module, and refuse sorry or native_decide in that module.
# A full `lake build CaLaw` is not run. Exit 0 only when every step passed.

set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1
export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
trap 'exit 143' TERM
trap 'exit 130' INT

fail=0
step() {
  local name="$1"
  shift
  echo "=== ${name}"
  if "$@"; then
    return 0
  fi
  echo "=== FAILED: ${name}"
  fail=1
  return 1
}

# The tree must be exactly the commit: no change, no new file a generator forgot to commit.
tree_clean() {
  git diff --exit-code --stat || return 1
  local extra
  extra="$(git ls-files --others --exclude-standard)"
  [ -z "$extra" ] || { echo "untracked files:"; echo "$extra"; return 1; }
}

no_sorry() {
  if grep -nE 'sorry|native_decide' "$1"; then
    echo "sorry or native_decide in $1"
    return 1
  fi
}

command -v lake >/dev/null 2>&1 || { echo "no lake on PATH: run narwhal-gate-deps.sh (as root on the gate host)"; exit 1; }
echo "gating $(git rev-parse HEAD) with $(lean --version 2>&1 | head -1)"

# Everything after this reads the source, so a failed fetch or parse ends the gate.
step "fetch source" sh tools/fetch-source.sh || exit 1
step "parse source" python3 tools/generate.py parse || exit 1
step "tree clean before generators" tree_clean || exit 1

step "check_counts" python3 tools/check_counts.py || true
step "check_design_rules" python3 tools/check_design_rules.py || true
step "check_golden --committed-only" python3 tools/check_golden.py --committed-only || true

shopt -s nullglob
generators=(tools/rules_pcmltfr-*.py)
echo "PCMLTFR generators: ${#generators[@]}"
for gen in "${generators[@]}"; do
  module="$(sed -n 's/^NAMESPACE = "\(CaLaw\.Rules\.Pcmltfr[A-Za-z0-9]*\)"$/\1/p' "$gen" | head -1)"
  if [ -z "$module" ]; then
    echo "=== FAILED: ${gen} names no CaLaw.Rules.Pcmltfr* NAMESPACE"
    fail=1
    continue
  fi
  lean_file="${module//.//}.lean"
  step "${gen}: runs" python3 "$gen" || continue
  step "${gen}: generated files match" tree_clean || { git checkout -q -- .; git clean -fdq; }
  step "${module}: lake build" lake build "$module" || true
  step "${module}: no sorry or native_decide" no_sorry "$lean_file" || true
done

if [ "$fail" -ne 0 ]; then
  echo "merge-gate: FAILED"
  exit 1
fi
echo "merge-gate: passed"
