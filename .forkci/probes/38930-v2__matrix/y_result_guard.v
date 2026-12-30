module main

fn y_maybe(round int) ?string {
	return 'r${round}'
}

fn case_y_result_guard(round int) {
	if text := y_maybe(round) {
		for _ in 0 .. 3 {
			cb := fn [text] () int {
				return text.len
			}
			check(cb() == 2, 1)
		}
		check(text == 'r${round}', 1)
	}
}
