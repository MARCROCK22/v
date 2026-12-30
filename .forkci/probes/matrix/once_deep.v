module main


fn case_once_deep(round int) {
	v := Deep{Item{'n${round}', ['t${round}']}, 1}
	cb := fn [v] () int {
		return v.item.tags[0].len
	}
	check(cb() == 2, 1)
}
