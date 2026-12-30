module main


fn case_after_owned(round int) {
	v := 'r${round}'.to_owned()
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
	check(v.len == 2, 1)
}
