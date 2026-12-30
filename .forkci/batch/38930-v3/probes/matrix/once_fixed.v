module main


fn case_once_fixed(round int) {
	v := ['a${round}', 'b${round}']!
	cb := fn [v] () int {
		return v[1].len
	}
	check(cb() == 2, 1)
}
