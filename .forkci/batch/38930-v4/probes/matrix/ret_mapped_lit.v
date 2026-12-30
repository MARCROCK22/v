module main

fn ret_mapped_lit_l(round int) []string {
	text := 'r0'
	return ['x', 'y'].map(fn [text] (s string) string {
		return text
	})
}

fn ret_mapped_lit_f(round int) string {
	l := ret_mapped_lit_l(round)
	return l[1]
}

fn case_ret_mapped_lit(round int) {
	got := ret_mapped_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
