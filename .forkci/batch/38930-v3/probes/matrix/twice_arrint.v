module main


fn case_twice_arrint(round int) {
	v := [round, 2]
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 2, 1)
}
