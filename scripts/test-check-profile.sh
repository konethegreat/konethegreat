#!/usr/bin/env bash
# Tests for scripts/check-profile.sh.
#
# Every case copies the repository's README.md, assets/ and docs/ into a fresh
# temporary fixture, applies one change and runs check-profile.sh against it,
# asserting the exit code and, for failures, that the output names the offender.
# Dashes are generated with printf byte escapes so this file contains none.
#
# Usage: scripts/test-check-profile.sh
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/.." && pwd)
checker="$script_dir/check-profile.sh"

tmp_root=$(mktemp -d)
trap 'rm -rf "$tmp_root"' EXIT

em_dash=$(printf '\xe2\x80\x94')
en_dash=$(printf '\xe2\x80\x93')

passed=0
failed=0

new_fixture() {
  local dir
  dir=$(mktemp -d "$tmp_root/fixture.XXXXXX")
  cp "$repo_root/README.md" "$dir/README.md"
  if [[ -d $repo_root/assets ]]; then cp -R "$repo_root/assets" "$dir/assets"; fi
  if [[ -d $repo_root/docs ]]; then cp -R "$repo_root/docs" "$dir/docs"; fi
  printf '%s\n' "$dir"
}

# run_case NAME EXPECTED_EXIT EXPECTED_OUTPUT_SUBSTRING SETUP_FUNCTION [EXTRA_ARG...]
run_case() {
  local name=$1 want=$2 needle=$3 setup=$4 dir out rc=0
  shift 4
  dir=$(new_fixture)
  "$setup" "$dir"
  out=$(bash "$checker" "$dir" "$@" 2>&1) || rc=$?
  if [[ $rc -eq $want && ( -z $needle || $out == *"$needle"* ) ]]; then
    printf 'PASS  %s (exit %d)\n' "$name" "$rc"
    passed=$((passed + 1))
  else
    printf 'FAIL  %s (exit %d, expected exit %d' "$name" "$rc" "$want"
    if [[ -n $needle ]]; then printf ' and output containing "%s"' "$needle"; fi
    printf ')\n'
    printf '%s\n' "$out" | sed 's/^/      /'
    failed=$((failed + 1))
  fi
}

svg_head='<svg xmlns="http://www.w3.org/2000/svg" width="10" height="10" viewBox="0 0 10 10">'

setup_clean() { :; }

setup_em_dash_readme() {
  printf '\nA sentence with an em dash %s here.\n' "$em_dash" >>"$1/README.md"
}

setup_en_dash_docs() {
  mkdir -p "$1/docs/guide/deep"
  printf '# Notes\n\nPages 1%s3.\n' "$en_dash" >"$1/docs/guide/deep/notes.md"
}

setup_en_dash_svg() {
  printf '%s\n  <title>A%sB</title>\n</svg>\n' "$svg_head" "$en_dash" >"$1/assets/dash.svg"
}

setup_img_new_host() {
  printf '\n<img src="https://example.com/x.png" alt="x" />\n' >>"$1/README.md"
}

setup_img_single_quotes() {
  printf "\n<img alt='y' src='https://example.com/y.png'>\n" >>"$1/README.md"
}

setup_srcset_new_host() {
  printf '\n<picture>\n  <source srcset="assets/banner.svg 1x, https://example.com/x-2x.png 2x" />\n  <img src="assets/banner.svg" alt="b" />\n</picture>\n' >>"$1/README.md"
}

setup_markdown_image() {
  printf '\n![z](https://example.com/z.png)\n' >>"$1/README.md"
}

setup_dot_dot_escape() {
  printf '\n<img src="https://raw.githubusercontent.com/konethegreat/konethegreat/output/../../main/x.svg" alt="d" />\n' >>"$1/README.md"
}

setup_svg_https_link() {
  printf '%s\n  <image href="https://example.com/x.png" width="10" height="10"/>\n</svg>\n' "$svg_head" >"$1/assets/external.svg"
}

setup_svg_http_link() {
  printf '%s\n  <a href="http://example.com/"><rect width="10" height="10"/></a>\n</svg>\n' "$svg_head" >"$1/assets/plain-http.svg"
}

setup_svg_xlink_namespace() {
  printf '<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="10" height="10">\n  <use xlink:href="#a"/>\n</svg>\n' >"$1/assets/xlink.svg"
}

setup_backslash_escape() {
  printf '\n<img src="assets\\..\\secret.svg" alt="b" />\n' >>"$1/README.md"
}

setup_encoded_dot_escape() {
  printf '\n<img src="assets/%%2e%%2e/secret.svg" alt="e" />\n' >>"$1/README.md"
}

setup_img_unquoted_new_host() {
  printf '\n<img src=https://example.com/u.png alt="u" />\n' >>"$1/README.md"
}

setup_img_unquoted_allowed() {
  printf '\n<img src=assets/banner.svg alt="u" />\n' >>"$1/README.md"
}

setup_img_empty_src() {
  printf '\n<img src="" alt="empty" />\n' >>"$1/README.md"
}

setup_img_dot_slash_assets() {
  printf '\n<img src="./assets/banner.svg" alt="b" />\n' >>"$1/README.md"
}

setup_missing_asset() {
  rm -f "$1/assets/card-timelex.svg"
}

setup_missing_dot_slash_asset() {
  printf '\n<img src="./assets/not-there.svg" alt="n" />\n' >>"$1/README.md"
}

setup_remote_assets_url() {
  printf '\n[Remote](https://github.com/konethegreat/konethegreat/blob/main/assets/not-local.svg)\n' >>"$1/README.md"
}

setup_missing_section() {
  sed -i.bak 's/^## How I work/## How I operate/' "$1/README.md"
  rm -f "$1/README.md.bak"
}

setup_out_of_order_sections() {
  sed -i.bak -e 's/^## Activity/## SWAP_MARK/' -e 's/^## About/## Activity/' \
    -e 's/^## SWAP_MARK/## About/' "$1/README.md"
  rm -f "$1/README.md.bak"
}

setup_missing_readme() {
  rm -f "$1/README.md"
}

setup_missing_root() {
  rm -rf "$1"
}

setup_duplicate_section() {
  printf '\n## About\n' >>"$1/README.md"
}

setup_mismatched_release_heading() {
  sed -i.bak 's/\(\*\*\[AgentOS Studio\][^\n]*\)release [0-9][0-9.]*/\1release 0.0.0/' "$1/README.md"
  rm -f "$1/README.md.bak"
}

setup_mismatched_release_alt() {
  sed -i.bak '/card-agentos-studio\.svg/s/Release [0-9][0-9.]*/Release 0.0.0/' "$1/README.md"
  rm -f "$1/README.md.bak"
}

setup_mismatched_release_svg_label() {
  sed -i.bak 's/RELEASE [0-9][0-9.]*/RELEASE 0.0.0/' "$1/assets/card-agentos-studio.svg"
  rm -f "$1/assets/card-agentos-studio.svg.bak"
}

setup_missing_release_svg_desc() {
  sed -i.bak '/<desc/s/Release [0-9][0-9A-Za-z.-]*//' "$1/assets/card-agentos-studio.svg"
  rm -f "$1/assets/card-agentos-studio.svg.bak"
}

setup_missing_release_svg_label() {
  sed -i.bak 's/RELEASE [0-9][0-9A-Za-z.-]*/RELEASE/' "$1/assets/card-agentos-studio.svg"
  rm -f "$1/assets/card-agentos-studio.svg.bak"
}

setup_missing_release_alt() {
  sed -i.bak '/card-agentos-studio\.svg/s/Release [0-9][0-9A-Za-z.-]*//' "$1/README.md"
  rm -f "$1/README.md.bak"
}

setup_missing_release_heading() {
  sed -i.bak '/\*\*\[AgentOS Studio\]/s/release [0-9][0-9A-Za-z.-]*//' "$1/README.md"
  rm -f "$1/README.md.bak"
}

echo "Testing scripts/check-profile.sh"
run_case "clean copy of the repository" 0 "check-profile: OK" setup_clean
run_case "em dash in README.md" 1 "README.md:" setup_em_dash_readme
run_case "en dash in docs/guide/deep/notes.md" 1 "docs/guide/deep/notes.md:3:" setup_en_dash_docs
run_case "en dash in assets/dash.svg" 1 "assets/dash.svg:2:" setup_en_dash_svg
run_case "README img src on a new host" 1 "https://example.com/x.png" setup_img_new_host
run_case "README img src on a new host, single quotes" 1 "https://example.com/y.png" setup_img_single_quotes
run_case "README srcset with one URL on a new host" 1 "srcset points outside the allowed image sources: https://example.com/x-2x.png" setup_srcset_new_host
run_case "README Markdown image on a new host" 1 "https://example.com/z.png" setup_markdown_image
run_case "README img src escaping the output prefix with .." 1 "output/../../main/x.svg" setup_dot_dot_escape
run_case "SVG in assets/ with an external https link" 1 "assets/external.svg:2: external reference" setup_svg_https_link
run_case "SVG in assets/ with an external http link" 1 "assets/plain-http.svg:2: external reference" setup_svg_http_link
run_case "SVG with only the svg and xlink xmlns declarations" 0 "check-profile: OK" setup_svg_xlink_namespace
run_case "README img src with a backslash" 1 "src points outside the allowed image sources: assets\\..\\secret.svg" setup_backslash_escape
run_case "README img src with an encoded dot (%2e)" 1 "src points outside the allowed image sources: assets/%2e%2e/secret.svg" setup_encoded_dot_escape
run_case "README img src unquoted on a new host" 1 "src points outside the allowed image sources: https://example.com/u.png" setup_img_unquoted_new_host
run_case "README img src unquoted under assets/" 0 "check-profile: OK" setup_img_unquoted_allowed
run_case "README img src empty" 1 "src points outside the allowed image sources: (empty)" setup_img_empty_src
run_case "README img src under ./assets/" 0 "check-profile: OK" setup_img_dot_slash_assets
run_case "README references a deleted assets/ file" 1 "local asset not found: assets/card-timelex.svg" setup_missing_asset
run_case "README references a missing ./assets/ file" 1 "local asset not found: assets/not-there.svg" setup_missing_dot_slash_asset
run_case "assets/ inside a remote URL is not a local path" 0 "check-profile: OK" setup_remote_assets_url
run_case "README missing the How I work heading" 1 "missing section heading: ## How I work" setup_missing_section
run_case "README with About and Activity swapped" 1 "out of order" setup_out_of_order_sections
run_case "missing README.md" 1 "README.md: not found" setup_missing_readme
run_case "missing root directory is a usage error" 2 "root directory not found" setup_missing_root
run_case "extra argument is a usage error" 2 "usage: check-profile.sh [root-dir]" setup_clean extra
run_case "README with a duplicate ## About heading" 1 "duplicate section heading: ## About" setup_duplicate_section
run_case "README AgentOS Studio heading release drift" 1 "AgentOS Studio project heading release 0.0.0 does not match" setup_mismatched_release_heading
run_case "README AgentOS Studio card alt release drift" 1 "AgentOS Studio card alt Release 0.0.0 does not match" setup_mismatched_release_alt
run_case "SVG AgentOS Studio RELEASE label drift" 1 "RELEASE 0.0.0 does not match <desc>" setup_mismatched_release_svg_label
run_case "SVG AgentOS Studio missing Release in <desc>" 1 "missing Release <version> in <desc>" setup_missing_release_svg_desc
run_case "SVG AgentOS Studio missing RELEASE label" 1 "missing RELEASE <version> label" setup_missing_release_svg_label
run_case "README AgentOS Studio missing Release in card alt text" 1 "missing Release <version> in AgentOS Studio card alt text" setup_missing_release_alt
run_case "README AgentOS Studio missing release in project heading" 1 "missing release <version> in AgentOS Studio project heading" setup_missing_release_heading

printf '%d passed, %d failed\n' "$passed" "$failed"
if [[ $failed -gt 0 ]]; then
  exit 1
fi
