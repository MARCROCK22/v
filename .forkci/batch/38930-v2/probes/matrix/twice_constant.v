module main


fn case_twice_constant(round int) {
	v := greeting
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 3, 1)
}
