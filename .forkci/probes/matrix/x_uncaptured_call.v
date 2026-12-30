module main


fn case_x_uncaptured_call(round int) {
	text := mk(round)
	check(text.len == 2, 1)
}
