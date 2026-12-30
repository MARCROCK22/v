module main

@[manualfree]
fn manual_loop_f(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
}

fn case_manual_loop(round int) {
	manual_loop_f(round)
}
