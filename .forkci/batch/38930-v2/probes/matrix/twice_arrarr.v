module main


fn case_twice_arrarr(round int) {
	v := [['a${round}']]
	a := fn [v] () int {
		return v[0][0].len
	}
	b := fn [v] () int {
		return v[0][0].len
	}
	check(a() + b() == 2 * 2, 1)
}
