module main


fn case_once_plus(round int) {
	v := 'r' + round.str()
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
