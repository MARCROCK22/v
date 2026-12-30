module main


fn case_after_alias(round int) {
	v := Text('r${round}')
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
	check(v.len == 2, 1)
}
