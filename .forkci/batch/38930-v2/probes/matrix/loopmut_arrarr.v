module main


fn case_loopmut_arrarr(round int) {
	mut v := [['a${round}']]
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v[0][0].len
		}
		check(cb() == 2, 1)
	}
}
