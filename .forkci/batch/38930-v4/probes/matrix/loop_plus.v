module main


fn case_loop_plus(round int) {
	v := 'r' + round.str()
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
