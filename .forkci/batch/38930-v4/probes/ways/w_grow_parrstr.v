module main

fn w_grow_parrstr_f(v []string, round int) [][]string {
	mut out := [][]string{}
	cb := fn [v] (mut l [][]string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_grow_parrstr_f(src, round)
	check(got[0] == ['r${round}', 'b'], 2)
	check(got[1] == ['r${round}', 'b'], 2)
}
