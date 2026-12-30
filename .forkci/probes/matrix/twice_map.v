module main


fn case_twice_map(round int) {
	v := {'k': 'v${round}'}
	a := fn [v] () int {
		return v['k'].len
	}
	b := fn [v] () int {
		return v['k'].len
	}
	check(a() + b() == 2 * 2, 1)
}
