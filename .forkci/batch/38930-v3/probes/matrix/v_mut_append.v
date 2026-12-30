module main

fn case_v_mut_append(round int) {
	mut text := 'r${round}'
	cb := fn [mut text] () int {
		text += 'x'
		return text.len
	}
	check(cb() == 3, 1)
	check(cb() == 4, 2)
	text += 'y'
	check(text == 'r${round}y', 3)
	check(cb() == 5, 4)
}
