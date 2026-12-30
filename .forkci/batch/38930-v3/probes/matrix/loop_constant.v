module main


fn case_loop_constant(round int) {
	v := greeting
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 3, 1)
	}
}
