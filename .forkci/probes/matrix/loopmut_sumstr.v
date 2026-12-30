module main


fn case_loopmut_sumstr(round int) {
	mut v := Value('s${round}')
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return (v as string).len
		}
		check(cb() == 2, 1)
	}
}
