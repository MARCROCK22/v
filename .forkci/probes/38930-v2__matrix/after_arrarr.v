module main


fn case_after_arrarr(round int) {
	v := [['a${round}']]
	{
		cb := fn [v] () int {
			return v[0][0].len
		}
		check(cb() == 2, 1)
	}
	check(v[0][0].len == 2, 1)
}
