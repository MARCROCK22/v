module main

fn x_param_use(text string) {
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
}

fn case_x_param(round int) {
	text := 'r${round}'
	x_param_use(text)
	check(text == 'r${round}', 1)
}
