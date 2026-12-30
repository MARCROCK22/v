module main

fn ret_elements_lit_l(names []string) []string {
	mut out := []string{}
	for text in names {
		cb := fn [text] () string {
			return text
		}
		out << cb()
	}
	return out
}

fn ret_elements_lit_f(round int) string {
	l := ret_elements_lit_l(['zz', 'r0'])
	return l[1]
}

fn case_ret_elements_lit(round int) {
	got := ret_elements_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
