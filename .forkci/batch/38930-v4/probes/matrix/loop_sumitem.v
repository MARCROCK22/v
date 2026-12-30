module main


fn case_loop_sumitem(round int) {
	v := Value(Item{'n${round}', ['t']})
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return (v as Item).name.len
		}
		check(cb() == 2, 1)
	}
}
