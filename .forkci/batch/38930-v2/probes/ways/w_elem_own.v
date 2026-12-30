module main

fn w_elem_own_f(round int) []string {
	v := 'r${round}'.to_owned()
	mut out := []string{}
	cb := fn [v] () string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_own(round int) {
	got := w_elem_own_f(round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
}
