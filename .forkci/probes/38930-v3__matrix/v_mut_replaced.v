module main

fn case_v_mut_replaced(round int) {
	mut text := 'r${round}'
	cb := fn [mut text] (n int) int {
		text = 'q${n}'
		return text.len
	}
	check(cb(1) == 2, 1)
	check(cb(22) == 3, 2)
	check(text == 'r${round}', 3)
}
