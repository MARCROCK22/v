module main


fn case_loopmut_struct(round int) {
	mut v := Item{'n${round}', ['t${round}']}
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.name.len + v.tags[0].len
		}
		check(cb() == 4, 1)
	}
}
