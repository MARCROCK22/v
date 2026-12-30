module main


fn case_twice_fixed(round int) {
	v := ['a${round}', 'b${round}']!
	a := fn [v] () int {
		return v[1].len
	}
	b := fn [v] () int {
		return v[1].len
	}
	check(a() + b() == 2 * 2, 1)
}
