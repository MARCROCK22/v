module main


fn case_x_used_after(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
