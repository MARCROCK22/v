module main


fn case_loop_map(round int) {
	v := {'k': 'v${round}'}
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v['k'].len
		}
		check(cb() == 2, 1)
	}
}
