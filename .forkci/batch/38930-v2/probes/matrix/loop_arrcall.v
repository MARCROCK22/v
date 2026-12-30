module main


fn case_loop_arrcall(round int) {
	v := mk_list(round)
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
}
