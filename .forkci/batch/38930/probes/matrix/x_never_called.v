module main


fn case_x_never_called(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		_ = cb
	}
	check(text == 'r${round}', 1)
}
