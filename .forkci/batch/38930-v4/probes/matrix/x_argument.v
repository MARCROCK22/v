module main


fn case_x_argument(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		n := call(fn [text] () int {
			return text.len
		})
		check(n == 2, 1)
	}
	check(text == 'r${round}', 1)
}
