#!/bin/sh
# Tab bar status for herdr: current kube context/namespace with a color marker per environment
out=$(kubectl config view --minify -o jsonpath='{.current-context} {..namespace}' 2>/dev/null) || exit 1
ctx=${out%% *}
ns=${out#* }
[ -n "$ctx" ] || exit 1

case $ctx in
  *prod*|*devops*) dot="🔴" ;;
  *accpt*)         dot="🟠" ;;
  *)               dot="🟢" ;;
esac
echo "$dot $ctx/${ns:-default}"
