module main

fn ret_elements_dyn_l(names []string) []string {
	mut out := []string{}
	for text in names {
		cb := fn [text] () string {
			return text
		}
		out << cb()
	}
	return out
}

fn ret_elements_dyn_f(round int) string {
	l := ret_elements_dyn_l(['zz', 'r${round}'])
	return l[1]
}

fn case_ret_elements_dyn(round int) {
	got := ret_elements_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
