module main


fn case_once_constant(round int) {
	v := greeting
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 3, 1)
}
