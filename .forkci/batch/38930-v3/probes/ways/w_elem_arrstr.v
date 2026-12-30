module main

fn w_elem_arrstr_f(round int) [][]string {
	v := ['r${round}', 'b']
	mut out := [][]string{}
	cb := fn [v] () []string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_arrstr(round int) {
	got := w_elem_arrstr_f(round)
	check(got[0] == ['r${round}', 'b'], 2)
	check(got[1] == ['r${round}', 'b'], 2)
}
