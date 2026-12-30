module main

fn w_elem_parrstr_f(v []string, round int) [][]string {
	mut out := [][]string{}
	cb := fn [v] () []string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_elem_parrstr_f(src, round)
	check(got[0] == ['r${round}', 'b'], 2)
	check(got[1] == ['r${round}', 'b'], 2)
}
