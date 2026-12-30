module main


fn case_once_interp(round int) {
	v := 'r${round}'
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
