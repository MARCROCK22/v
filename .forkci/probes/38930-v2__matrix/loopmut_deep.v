module main


fn case_loopmut_deep(round int) {
	mut v := Deep{Item{'n${round}', ['t${round}']}, 1}
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.item.tags[0].len
		}
		check(cb() == 2, 1)
	}
}
