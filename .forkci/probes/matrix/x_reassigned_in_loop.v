module main


fn case_x_reassigned_in_loop(round int) {
	mut text := 'r${round}'
	for k in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		text = 'q${k}'
		check(cb() == 2, 1)
	}
	check(text == 'q2', 1)
}
