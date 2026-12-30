module main


fn case_twice_owned(round int) {
	v := 'r${round}'.to_owned()
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 2, 1)
}
