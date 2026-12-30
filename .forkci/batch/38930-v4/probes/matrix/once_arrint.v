module main


fn case_once_arrint(round int) {
	v := [round, 2]
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
