module main


fn case_once_arrcall(round int) {
	v := mk_list(round)
	cb := fn [v] () int {
		return v[1].len
	}
	check(cb() == 2, 1)
}
