module main


fn case_y_map_call(round int) {
	text := 'r${round}'
	out := [1, 2, 3].map(fn [text] (n int) string {
		return '${n}${text}'
	})
	check(out[2] == '3r${round}', 1)
	check(text == 'r${round}', 1)
}
