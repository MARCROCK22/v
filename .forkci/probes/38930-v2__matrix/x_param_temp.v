module main

fn x_param_temp_use(text string) {
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
}

fn case_x_param_temp(round int) {
	x_param_temp_use('r${round}')
}
