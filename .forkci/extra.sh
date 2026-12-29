cd new
run() { local p=$1 id=$2 out=$3; d=$(mktemp -d); cp .forkci/probes/$p/main.v $d/; (cd $d && V_DBG=$([ -z "$id" ] && echo 1) V_DBG_IDENT=$id VTMP=$d VCACHE=$d/c timeout 170 "$NEWV" -no-parallel run main.v) > "$RESULT/dbg_$out.txt" 2>&1; echo "$out $(grep -c . "$RESULT/dbg_$out.txt")"; }
run 38921_outer same_T_string 38921_ident &
run 38921_outer '' 38921_infer &
run 38908_k2 '' k2 &
run 38908_k7 '' k7 &
wait
run 38908_l1 '' l1 &
run op_in_op_g_same show_T op_same &
run op_in_op_g_other show_T op_other &
run 38909_array_param '' array_param &
wait
exit 0
