module main


fn case_once_map(round int) {
	v := {'k': 'v${round}'}
	cb := fn [v] () int {
		return v['k'].len
	}
	check(cb() == 2, 1)
}
