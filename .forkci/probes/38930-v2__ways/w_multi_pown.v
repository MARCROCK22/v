module main

fn w_multi_pown_f(v string, round int) string {
	cb := fn [v] () (string, string) {
		return v, v
	}
	a, b := cb()
	check(a == 'r${round}', 1)
	return b
}

fn case_w_multi_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_multi_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
