module main


fn case_twice_plus(round int) {
	v := 'r' + round.str()
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 2, 1)
}
