module main


fn case_loopmut_sumitem(round int) {
	mut v := Value(Item{'n${round}', ['t']})
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return (v as Item).name.len
		}
		check(cb() == 2, 1)
	}
}
