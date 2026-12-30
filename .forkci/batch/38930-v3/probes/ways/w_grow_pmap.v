module main

fn w_grow_pmap_f(v map[string]string, round int) []map[string]string {
	mut out := []map[string]string{}
	cb := fn [v] (mut l []map[string]string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_grow_pmap_f(src, round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
