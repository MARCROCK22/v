module main


fn case_loopmut_option(round int) {
	mut v := ?string('o${round}')
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return (v or { "" }).len
		}
		check(cb() == 2, 1)
	}
}
