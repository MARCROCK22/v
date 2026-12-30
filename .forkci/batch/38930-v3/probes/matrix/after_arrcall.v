module main


fn case_after_arrcall(round int) {
	v := mk_list(round)
	{
		cb := fn [v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
	check(v[1].len == 2, 1)
}
