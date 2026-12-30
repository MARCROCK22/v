module main

fn w_grow_plit_f(v string, round int) []string {
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_plit(round int) {
	src := 'r0'
	got := w_grow_plit_f(src, round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
	check(src == 'r0', 3)
}
