module main


fn case_twice_deep(round int) {
	v := Deep{Item{'n${round}', ['t${round}']}, 1}
	a := fn [v] () int {
		return v.item.tags[0].len
	}
	b := fn [v] () int {
		return v.item.tags[0].len
	}
	check(a() + b() == 2 * 2, 1)
}
