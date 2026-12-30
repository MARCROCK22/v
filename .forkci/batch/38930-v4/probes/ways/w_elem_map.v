module main

fn w_elem_map_f(round int) []map[string]string {
	v := {'a': 'r${round}'}
	mut out := []map[string]string{}
	cb := fn [v] () map[string]string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_map(round int) {
	got := w_elem_map_f(round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
