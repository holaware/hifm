#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-only
# Run all C unit tests, or pass the name of one test.
set -ef
cd "$(dirname "$0")/.."

tests='backup_test smk_flash_test smk_wheel_test ldr_screen_test'
selected=${1-}
if [ "$#" -gt 1 ]; then
  echo "Usage: sh tests/run_unit_tests.sh [test]" >&2
  echo "Available tests: $tests" >&2
  exit 2
fi
if [ -n "$selected" ]; then
  match=
  for test_name in $tests; do
    if [ "$test_name" = "$selected" ]; then
      match=$test_name
      break
    fi
  done
  if [ -z "$match" ]; then
    echo "Unknown unit test: $selected" >&2
    echo "Available tests: $tests" >&2
    exit 2
  fi
  tests=$match
fi

# The inherited suite supplies its output directory to retain loader snapshots.
if [ -n "${UNIT_TEST_OUTPUT_DIR:-}" ]; then
  out=$UNIT_TEST_OUTPUT_DIR
  mkdir -p "$out"
else
  out=$(mktemp -d "${TMPDIR:-/tmp}/hifm-unit-tests.XXXXXX")
  trap 'rm -rf -- "$out"' EXIT
fi

run_test() {
  name=$1
  case "$name" in
  backup_test) set -- -Ifirmware/hal -Ifirmware/src ;;
  smk_flash_test) set -- -DBOARD_SMK37=1 -Ifirmware/hal ;;
  *) set -- ;;
  esac
  echo "== $name"
  ${CC:-cc} -O1 -Wall -Wno-unused-function "$@" -o "$out/$name" "tests/unit/$name.c" || return
  if [ "$name" = ldr_screen_test ] && [ -n "${UNIT_TEST_OUTPUT_DIR:-}" ]; then
    "$out/$name" "$out"
  else
    "$out/$name"
  fi
}

failed=0
for test_name in $tests; do
  run_test "$test_name" || failed=1
done
exit "$failed"
