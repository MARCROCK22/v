module main


fn case_after_plus(round int) {
	v := 'r' + round.str()
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
	check(v.len == 2, 1)
}
