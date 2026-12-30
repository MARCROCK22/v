module main

fn option_two_f(text ?string) int {
	a := fn [text] () int {
		t := text or { return 0 }
		return t.len
	}
	b := fn [text] () int {
		t := text or { return 0 }
		return t.len
	}
	return a() + b()
}

fn case_option_two(round int) {
	text := 'r${round}'
	check(option_two_f(text) == 4, 1)
	check(text.len == 2, 2)
}
