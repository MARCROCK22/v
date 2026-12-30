module main


fn case_x_never_made(round int) {
	text := 'r${round}'
	if round > 100 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
