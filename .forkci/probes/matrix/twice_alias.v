module main


fn case_twice_alias(round int) {
	v := Text('r${round}')
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 2, 1)
}
