module main


fn case_x_ifexpr(round int) {
	text := if round % 2 == 0 { 'e${round}' } else { 'odd' }
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() >= 2, 1)
	}
	check(text.len >= 2, 1)
}
