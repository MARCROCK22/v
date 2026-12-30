module main


fn case_twice_fncall(round int) {
	v := mk(round)
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 2, 1)
}
