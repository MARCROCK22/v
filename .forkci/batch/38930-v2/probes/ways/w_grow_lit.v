module main

fn w_grow_lit_f(round int) []string {
	v := 'r0'
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_lit(round int) {
	got := w_grow_lit_f(round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
}
