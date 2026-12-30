module main


fn case_loop_option(round int) {
	v := ?string('o${round}')
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return (v or { "" }).len
		}
		check(cb() == 2, 1)
	}
}
