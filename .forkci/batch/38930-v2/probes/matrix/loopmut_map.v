module main


fn case_loopmut_map(round int) {
	mut v := {'k': 'v${round}'}
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v['k'].len
		}
		check(cb() == 2, 1)
	}
}
