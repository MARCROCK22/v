module main


fn case_after_map(round int) {
	v := {'k': 'v${round}'}
	{
		cb := fn [v] () int {
			return v['k'].len
		}
		check(cb() == 2, 1)
	}
	check(v['k'].len == 2, 1)
}
