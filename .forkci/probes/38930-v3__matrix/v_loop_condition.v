module main

fn case_v_loop_condition(round int) {
	text := 'r${round}'
	mut i := 0
	for i < call(fn [text] () int {
		return text.len
	}) {
		i++
	}
	check(i == 2, 1)
	check(text == 'r${round}', 2)
}
