module main


fn case_x_moved_after(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	other := text
	check(take(other) == 2, 1)
}
