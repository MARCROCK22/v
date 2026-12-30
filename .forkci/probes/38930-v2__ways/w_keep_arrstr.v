module main

fn w_keep_arrstr_keep(mut l [][]string, x []string) {
	l << x
}

fn w_keep_arrstr_f(round int) [][]string {
	v := ['r${round}', 'b']
	mut out := [][]string{}
	cb := fn [v] (mut l [][]string) {
		w_keep_arrstr_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_arrstr(round int) {
	got := w_keep_arrstr_f(round)
	check(got[0] == ['r${round}', 'b'], 2)
	check(got[1] == ['r${round}', 'b'], 2)
}
