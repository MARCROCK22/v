module main


fn case_x_mut_written(round int) {
	mut text := 'r${round}'
	for _ in 0 .. 2 {
		cb := fn [mut text] () int {
			text += 'x'
			return text.len
		}
		check(cb() == 3 && cb() == 4, 1)
	}
	check(text == 'r${round}', 1)
}
