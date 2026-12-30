module main


fn case_twice_integer(round int) {
	v := 2
	a := fn [v] () int {
		return v
	}
	b := fn [v] () int {
		return v
	}
	check(a() + b() == 2 * 2, 1)
}
