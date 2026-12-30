module main


fn case_once_arrstr(round int) {
	v := ['a${round}', 'b${round}']
	cb := fn [v] () int {
		return v[1].len
	}
	check(cb() == 2, 1)
}
