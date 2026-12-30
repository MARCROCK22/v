module main

fn w_elem_pmap_f(v map[string]string, round int) []map[string]string {
	mut out := []map[string]string{}
	cb := fn [v] () map[string]string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_elem_pmap_f(src, round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
