module main

fn ret_mapped_dyn_l(round int) []string {
	text := 'r${round}'
	return ['x', 'y'].map(fn [text] (s string) string {
		return text
	})
}

fn ret_mapped_dyn_f(round int) string {
	l := ret_mapped_dyn_l(round)
	return l[1]
}

fn case_ret_mapped_dyn(round int) {
	got := ret_mapped_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
