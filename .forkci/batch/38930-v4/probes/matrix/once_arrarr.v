module main


fn case_once_arrarr(round int) {
	v := [['a${round}']]
	cb := fn [v] () int {
		return v[0][0].len
	}
	check(cb() == 2, 1)
}
