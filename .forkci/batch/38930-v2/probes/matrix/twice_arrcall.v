module main


fn case_twice_arrcall(round int) {
	v := mk_list(round)
	a := fn [v] () int {
		return v[1].len
	}
	b := fn [v] () int {
		return v[1].len
	}
	check(a() + b() == 2 * 2, 1)
}
