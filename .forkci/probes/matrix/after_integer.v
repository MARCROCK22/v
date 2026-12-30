module main


fn case_after_integer(round int) {
	v := 2
	{
		cb := fn [v] () int {
			return v
		}
		check(cb() == 2, 1)
	}
	check(v == 2, 1)
}
