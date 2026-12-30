module main


fn case_loop_sumstr(round int) {
	v := Value('s${round}')
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return (v as string).len
		}
		check(cb() == 2, 1)
	}
}
