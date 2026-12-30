module main


fn case_after_fixed(round int) {
	v := ['a${round}', 'b${round}']!
	{
		cb := fn [v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
	check(v[1].len == 2, 1)
}
