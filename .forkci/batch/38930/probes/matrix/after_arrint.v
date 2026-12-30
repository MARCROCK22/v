module main


fn case_after_arrint(round int) {
	v := [round, 2]
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
	check(v.len == 2, 1)
}
