module main


fn case_loopmut_fncall(round int) {
	mut v := mk(round)
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
