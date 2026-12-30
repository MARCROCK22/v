module main

fn w_many_parrstr_f(v []string, round int) []string {
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_many_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_many_parrstr_f(src, round)
	check(got.len == 4 && got[0] == 'r${round}', 2)
}
