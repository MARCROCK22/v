module main

fn w_grow_pdyn_f(v string, round int) []string {
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_pdyn(round int) {
	src := 'r${round}'
	got := w_grow_pdyn_f(src, round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
