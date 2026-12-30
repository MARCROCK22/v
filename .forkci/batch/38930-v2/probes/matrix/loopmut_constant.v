module main


fn case_loopmut_constant(round int) {
	mut v := greeting
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 3, 1)
	}
}
