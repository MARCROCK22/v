# The messages of the programs go to the log as well, so a failed upload does not lose them. Then the generated C of cmd/v.
cat "$RESULT"/probes-*.txt
cp "$NEWV" base/vn; cd base; t=$(mktemp -d)
(VTMP=$t/b VCACHE=$t/b ./v -nocache -o "$t/b.c" cmd/v > "$t/b.log" 2>&1; echo "cmd/v base rc=$?") & (VTMP=$t/n VCACHE=$t/n ./vn -nocache -o "$t/n.c" cmd/v > "$t/n.log" 2>&1; echo "cmd/v patched rc=$?") & wait
clean() { grep -avE '^_SL\(_s[0-9]+, "([0-9a-f]{7}", 7|.*/base/(v|vn)", )' "$1"; }
diff <(clean "$t/b.c") <(clean "$t/n.c") > "$RESULT/cmdv.diff"; echo "cmd/v: $(wc -c < "$t/b.c") bytes of C, $(grep -c '^[<>]' "$RESULT/cmdv.diff") lines differ"; head -80 "$RESULT/cmdv.diff" | cut -c1-240
exit 0
