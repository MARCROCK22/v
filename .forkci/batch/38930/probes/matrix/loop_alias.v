module main


fn case_loop_alias(round int) {
	v := Text('r${round}')
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
