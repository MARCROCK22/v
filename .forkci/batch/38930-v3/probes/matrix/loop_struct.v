module main


fn case_loop_struct(round int) {
	v := Item{'n${round}', ['t${round}']}
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.name.len + v.tags[0].len
		}
		check(cb() == 4, 1)
	}
}
