module main


fn case_y_defer(round int) {
	text := 'r${round}'
	defer {
		check(text == 'r${round}', 1)
	}
	cb := fn [text] () int {
		return text.len
	}
	check(cb() == 2, 1)
}
