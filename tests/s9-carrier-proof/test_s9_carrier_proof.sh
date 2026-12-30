#!/bin/bash
# iPhone 16 family: the write plan, and one store seen to land before it is used.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); src="$here/../../Cyanide/terminus/sources"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
includes=(); while IFS= read -r d; do includes+=(-I "$d"); done < <(find "$src" -name '*.h' -exec dirname {} \; | sort -u)
clang -w -fobjc-arc -include objc/runtime.h -framework Foundation -framework CoreFoundation -framework IOKit \
  "${includes[@]}" -I "$src/../third_party/libgrabkernel2/include" -undefined dynamic_lookup "$here/proof.m" "$src/krw/krw_util.m" -o "$tmp/t"
"$tmp/t"
