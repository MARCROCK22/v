module main


fn case_after_interp(round int) {
	v := 'r${round}'
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
	check(v.len == 2, 1)
}
