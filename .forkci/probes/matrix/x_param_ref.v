module main

fn x_param_ref_use(text &string) {
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
}

fn case_x_param_ref(round int) {
	text := 'r${round}'
	x_param_ref_use(&text)
	check(text == 'r${round}', 1)
}
