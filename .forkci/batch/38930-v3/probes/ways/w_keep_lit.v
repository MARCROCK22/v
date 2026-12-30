module main

fn w_keep_lit_keep(mut l []string, x string) {
	l << x
}

fn w_keep_lit_f(round int) []string {
	v := 'r0'
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		w_keep_lit_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_lit(round int) {
	got := w_keep_lit_f(round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
}
