module main

fn w_elem_lit_f(round int) []string {
	v := 'r0'
	mut out := []string{}
	cb := fn [v] () string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_lit(round int) {
	got := w_elem_lit_f(round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
}
