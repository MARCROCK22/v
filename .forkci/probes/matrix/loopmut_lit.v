module main


fn case_loopmut_lit(round int) {
	mut v := 'rr'
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
