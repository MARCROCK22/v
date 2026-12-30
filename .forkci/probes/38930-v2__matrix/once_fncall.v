module main


fn case_once_fncall(round int) {
	v := mk(round)
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
