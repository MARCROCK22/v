module main

fn case_v_short_circuit(round int) {
	text := 'r${round}'
	mut n := 0
	for k in 0 .. 3 {
		if k > 0 && call(fn [text] () int {
			return text.len
		}) == 2 {
			n++
		}
	}
	check(n == 2, 1)
	check(text == 'r${round}', 2)
}
