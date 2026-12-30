module main

fn w_keep_pown_keep(mut l []string, x string) {
	l << x
}

fn w_keep_pown_f(v string, round int) []string {
	mut out := []string{}
	cb := fn [v] (mut l []string) {
		w_keep_pown_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_keep_pown_f(src, round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
