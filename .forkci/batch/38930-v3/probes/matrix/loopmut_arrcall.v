module main


fn case_loopmut_arrcall(round int) {
	mut v := mk_list(round)
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
}
