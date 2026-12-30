module main

@[manualfree]
fn manual_two_f(round int) {
	text := 'r${round}'
	a := fn [text] () int {
		return text.len
	}
	b := fn [text] () int {
		return text[0]
	}
	check(a() == 2 && b() == `r`, 1)
}

fn case_manual_two(round int) {
	manual_two_f(round)
}
