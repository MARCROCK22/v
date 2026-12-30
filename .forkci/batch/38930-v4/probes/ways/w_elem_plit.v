module main

fn w_elem_plit_f(v string, round int) []string {
	mut out := []string{}
	cb := fn [v] () string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_plit(round int) {
	src := 'r0'
	got := w_elem_plit_f(src, round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
	check(src == 'r0', 3)
}
