module main


fn case_after_struct(round int) {
	v := Item{'n${round}', ['t${round}']}
	{
		cb := fn [v] () int {
			return v.name.len + v.tags[0].len
		}
		check(cb() == 4, 1)
	}
	check(v.name.len + v.tags[0].len == 4, 1)
}
