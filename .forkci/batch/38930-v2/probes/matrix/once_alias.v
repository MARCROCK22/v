module main


fn case_once_alias(round int) {
	v := Text('r${round}')
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}
