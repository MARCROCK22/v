module main


fn case_x_cond(round int) {
	text := 'r${round}'
	for k in 0 .. 4 {
		if k % 2 == 0 {
			cb := fn [text] () int {
				return text.len
			}
			check(cb() == 2, 1)
		}
	}
	check(text == 'r${round}', 1)
}
