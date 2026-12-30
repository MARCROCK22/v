module main


fn case_once_struct(round int) {
	v := Item{'n${round}', ['t${round}']}
	cb := fn [v] () int {
		return v.name.len + v.tags[0].len
	}
	check(cb() == 4, 1)
}
