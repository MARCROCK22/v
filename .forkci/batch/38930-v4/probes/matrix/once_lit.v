module main


fn case_once_lit(round int) {
	v := 'rr'
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
