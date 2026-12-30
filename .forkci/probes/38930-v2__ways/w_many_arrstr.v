module main

fn w_many_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_many_arrstr(round int) {
	got := w_many_arrstr_f(round)
	check(got.len == 4 && got[0] == 'r${round}', 2)
}
