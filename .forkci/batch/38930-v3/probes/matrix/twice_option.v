module main


fn case_twice_option(round int) {
	v := ?string('o${round}')
	a := fn [v] () int {
		return (v or { "" }).len
	}
	b := fn [v] () int {
		return (v or { "" }).len
	}
	check(a() + b() == 2 * 2, 1)
}
