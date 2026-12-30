module main


fn case_once_owned(round int) {
	v := 'r${round}'.to_owned()
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
