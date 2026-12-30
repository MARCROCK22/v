module main

fn y_generic_local_use[T](n T) {
	text := 'r${n}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	check(text.len == 2, 1)
}

fn case_y_generic_local(round int) {
	y_generic_local_use(round)
}
