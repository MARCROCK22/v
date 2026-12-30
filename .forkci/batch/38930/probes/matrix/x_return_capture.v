module main


fn case_x_return_capture(round int) {
	text := 'r${round}'
	cb := fn [text] () string {
		return text
	}
	a := cb()
	b := cb()
	check(a == b && text == a, 1)
}
