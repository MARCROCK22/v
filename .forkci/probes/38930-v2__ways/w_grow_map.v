module main

fn w_grow_map_f(round int) []map[string]string {
	v := {'a': 'r${round}'}
	mut out := []map[string]string{}
	cb := fn [v] (mut l []map[string]string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_map(round int) {
	got := w_grow_map_f(round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
