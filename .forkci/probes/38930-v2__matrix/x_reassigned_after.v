module main


fn case_x_reassigned_after(round int) {
	mut text := 'r${round}'
	cb := fn [text] () string {
		return 'c${text}'
	}
	text = 'zz${round}'
	check(cb() == 'cr${round}', 1)
	check(text == 'zz${round}', 1)
}
