module main


fn case_after_constant(round int) {
	v := greeting
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 3, 1)
	}
	check(v.len == 3, 1)
}
