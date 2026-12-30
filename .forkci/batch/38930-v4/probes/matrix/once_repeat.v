module main


fn case_once_repeat(round int) {
	v := 'r'.repeat(2)
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
