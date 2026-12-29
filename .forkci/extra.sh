# A program with clashing module names, with the fix, must print what its copy without the clash prints on the base.
P=$PWD/new/.forkci/probes; rc=0
for f in "" "-cc gcc" "-no-parallel" "-nocache"; do for n in sib imp glob arr; do
  T=$(mktemp -d); export VTMP=$T VCACHE=$T/c
  a=$(cd $P/${n}ctl && timeout 200 "$BASEV" $f run . 2>&1); ra=$?; b=$(cd $P/$n && timeout 200 "$NEWV" $f run . 2>&1); rb=$?
  b2=$(cd $P/$n && timeout 200 "$NEWV" $f run . 2>&1)
  if [ $ra = 0 ] && [ $rb = 0 ] && [ "$a" = "$b" ] && [ "$b" = "$b2" ]; then echo "SAME $n [$f]"; else echo "DIFF $n [$f] control rc=$ra fixed rc=$rb"; diff <(echo "$a") <(echo "$b") | head -12 | cut -c1-220; diff <(echo "$b") <(echo "$b2") | head -4; fi
done; done
exit 0
