#!/usr/bin/env bash
set -euo pipefail

assert_file() {
  local path="$1"
  [[ -f "$path" ]] || {
	echo "Expected file to exist: $path" >&2
	exit 1
  }
}

assert_creates() {
  local output="$1"
  shift

  "$@"
  assert_file "$output"
}

assert_fails() {
  if "$@" >/dev/null 2>&1; then
    echo "Expected command to fail: $*" >&2
    exit 1
  fi
}

mkdir -p out
rm -f out/*

assert_creates out/2x3_b.jpg     ../bin/border        -O out/2x3_b.jpg     2x3.jpg
assert_creates out/2x3_4x5b.jpg  ../bin/border -r 4x5 -O out/2x3_4x5b.jpg  2x3.jpg

assert_creates out/2x3_b_web.jpg ../bin/websize       -O out/2x3_b_web.jpg out/2x3_b.jpg

assert_creates out/2x3+2x3_h.jpg ../bin/collage -o h  -O out/2x3+2x3_h.jpg 2x3.jpg 2x3.jpg
assert_creates out/2x3+4x5_h.jpg ../bin/collage       -O out/2x3+4x5_h.jpg 2x3.jpg 4x5.jpg
assert_creates out/2x3+3x2_v.jpg ../bin/collage       -O out/2x3+3x2_v.jpg 2x3.jpg 3x2.jpg
assert_creates out/3x2+3x2_v.jpg ../bin/collage -o v  -O out/3x2+3x2_v.jpg 3x2.jpg 3x2.jpg

assert_fails ../bin/border
assert_fails ../bin/border -r bogus 2x3.jpg
assert_fails ../bin/collage         2x3.jpg
assert_fails ../bin/collage -o x    2x3.jpg 2x3.jpg
assert_fails ../bin/websize         missing-file.jpg

echo "All tests passed"

