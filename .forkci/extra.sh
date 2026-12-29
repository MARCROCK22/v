cd new
for p in 38921_issue 38921_int_user 38909_issue 38909_map; do d=$(mktemp -d); cp .forkci/probes/$p/main.v $d/; echo "== $p"; (cd $d && V_DBG=1 VTMP=$d VCACHE=$d/c timeout 170 "$NEWV" -no-parallel run main.v) > "$RESULT/dbg_$p.txt" 2>&1; grep -c . "$RESULT/dbg_$p.txt"; done
exit 0
