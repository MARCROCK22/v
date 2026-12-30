module main

@[manualfree]
fn manual_returned_f(round int) string {
	text := 'r${round}'
	for _ in 0 .. 3 {
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 2, 1)
	}
	return text
}

fn case_manual_returned(round int) {
	got := manual_returned_f(round)
	check(got == 'r${round}', 2)
}
