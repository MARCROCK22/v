module main

fn w_keep_pmap_keep(mut l []map[string]string, x map[string]string) {
	l << x
}

fn w_keep_pmap_f(v map[string]string, round int) []map[string]string {
	mut out := []map[string]string{}
	cb := fn [v] (mut l []map[string]string) {
		w_keep_pmap_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_keep_pmap_f(src, round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
