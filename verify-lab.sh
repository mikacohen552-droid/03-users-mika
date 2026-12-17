#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
git branch --show-current
getent group bit_management bit_kitchen bit_marketing
for pair in dana:management yossi:kitchen noa:marketing mika:management raz:kitchen tamar:marketing; do
  user=${pair%:*}
  id "$user"
  test "$(id -gn "$user")" = "bit_${pair#*:}"
  for dir in kitchen management marketing; do
    sudo -u "$user" test -r "$dir"
    sudo -u "$user" test -x "$dir"
    if sudo -u "$user" test -w "$dir"; then
      echo "$user $dir rwx"
      test "$dir" = "${pair#*:}"
    else
      echo "$user $dir r-x"
      test "$dir" != "${pair#*:}"
    fi
  done
done
ls -ld kitchen management marketing
ls -l management/budget-2027 kitchen/recipes management/mika.txt
