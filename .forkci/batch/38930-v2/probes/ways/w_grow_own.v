module main

fn w_grow_own_f(round int) []string {
	v := 'r${round}'.to_owned()
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_own(round int) {
	got := w_grow_own_f(round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
}
