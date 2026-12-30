module main

const const_lit_c = 'r0'

fn const_lit_f() string {
	text := const_lit_c
	cb := fn [text] () string {
		return text
	}
	return cb()
}

fn case_const_lit(round int) {
	got := const_lit_f()
	check(got == 'r0', 1)
	check(const_lit_c == 'r0', 2)
}
