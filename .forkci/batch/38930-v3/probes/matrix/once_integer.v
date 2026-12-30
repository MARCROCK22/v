module main


fn case_once_integer(round int) {
	v := 2
	cb := fn [v] () int {
		return v
	}
	check(cb() == 2, 1)
}
