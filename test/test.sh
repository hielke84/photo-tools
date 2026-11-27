#!/usr/bin/env bash
set -euo pipefail

main() {
  mkdir -p out
  rm -f out/*

  assert_creates out/2x3_b.jpg     ../bin/border        -O out 2x3.jpg
  assert_creates out/2x3_4x5b.jpg  ../bin/border -r 4x5 -O out 2x3.jpg

  assert_creates out/2x3_b_web.jpg ../bin/websize -w 100 -O out out/2x3_b.jpg

  assert_creates out/2x3+2x3_h.jpg ../bin/collage -o h  -O out 2x3.jpg 2x3.jpg
  assert_creates out/2x3+4x5_h.jpg ../bin/collage       -O out 2x3.jpg 4x5.jpg
  assert_creates out/2x3+3x2_v.jpg ../bin/collage       -O out 2x3.jpg 3x2.jpg
  assert_creates out/3x2+3x2_v.jpg ../bin/collage -o v  -O out 3x2.jpg 3x2.jpg

  assert_creates out/2x3+2x3_h_web.jpg ../bin/websize -w 100 -O out out/2x3+2x3_h.jpg

  assert_fails ../bin/border
  assert_fails ../bin/border -r bogus 2x3.jpg
  assert_fails ../bin/collage         2x3.jpg
  assert_fails ../bin/collage -o x    2x3.jpg 2x3.jpg
  assert_fails ../bin/websize         missing-file.jpg
  assert_fails ../bin/websize         out/2x3_b.jpg

  for option in -O --output -c --color -w --width -r --ratio; do
    assert_fails ../bin/border "$option"
    assert_fails ../bin/border "$option" ""
  done
  for option in -O --output -c --color -w --width -o --orientation; do
    assert_fails ../bin/collage "$option"
    assert_fails ../bin/collage "$option" ""
  done
  for option in -O --output -w --width; do
    assert_fails ../bin/websize "$option"
    assert_fails ../bin/websize "$option" ""
  done
}

color_message() {
  local color="$1"
  local message="$2"
  if [[ -t 1 && -z "${NO_COLOR:-}" && "${TERM:-}" != dumb ]]; then
    printf '\033[%sm%s\033[0m\n' "$color" "$message"
  else
    printf '%s\n' "$message"
  fi
}

test_message() {
  color_message 36 "$1"
}

success_message() {
  color_message 32 "$1"
}

fail_message() {
  color_message 31 "$1" >&2
}

assert_creates() {
  local output="$1"
  shift

  echo
  test_message "Assert: \"$*\" creates \"$output\""

  if "$@"; then
    if [[ -f "$output" ]]; then
      success_message "SUCCESS"
    else
      fail_message "FAIL: file does not exist: $output"
      exit 1
    fi
  else
    fail_message "FAIL: command failed: $*"
    exit 1
  fi
}

assert_fails() {
  echo
  test_message "Assert: \"$*\" fails"

  if "$@"  2>&1; then
    fail_message "FAIL"
    exit 1
  fi
  success_message "SUCCESS"
}

main
