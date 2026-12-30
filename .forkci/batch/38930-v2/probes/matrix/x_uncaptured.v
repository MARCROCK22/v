module main


fn case_x_uncaptured(round int) {
	text := 'r${round}'
	check(text.len == 2, 1)
}
