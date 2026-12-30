module main

@[manualfree]
fn manual_after_f(round int) {
	text := 'r${round}'
	if round >= 0 {
		a := fn [text] () int {
			return text.len
		}
		check(a() == 2, 1)
	}
	check(text == 'r${round}', 2)
}

fn case_manual_after(round int) {
	manual_after_f(round)
}
