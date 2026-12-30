module main

fn w_same_pown_same(x string) string {
	return x
}

fn w_same_pown_f(v string, round int) string {
	cb := fn [v] () string {
		return w_same_pown_same(v)
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_same_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_same_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
