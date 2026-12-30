module main

fn rewritten_f(round int) {
	mut text := 'r${round}'
	a := fn [text] () int {
		return text.len
	}
	text = 'other${round}'
	b := fn [text] () int {
		return text.len
	}
	check(a() == 2 && b() == 6 && text.len == 6, 1)
}

fn case_rewritten(round int) {
	rewritten_f(round)
}
