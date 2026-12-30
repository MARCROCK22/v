module main

fn case_v_result_twice(round int) {
	text := 'r${round}'
	cb := fn [text] () string {
		return text
	}
	mut res := ''
	res = cb()
	res = cb()
	check(res == 'r${round}', 1)
	check(text == 'r${round}', 2)
}
