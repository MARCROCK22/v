module main


fn case_loop_arrarr(round int) {
	v := [['a${round}']]
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v[0][0].len
		}
		check(cb() == 2, 1)
	}
}
