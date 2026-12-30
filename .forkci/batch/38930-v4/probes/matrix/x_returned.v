module main

fn x_returned_make(round int) fn () int {
	text := 'r${round}'
	return fn [text] () int {
		return text.len
	}
}

fn case_x_returned(round int) {
	f := x_returned_make(round)
	check(f() == 2 && f() == 2, 1)
}
