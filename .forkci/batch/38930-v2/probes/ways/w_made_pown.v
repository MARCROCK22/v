module main

fn w_made_pown_make(v string, round int) fn () string {
	return fn [v] () string {
		return v
	}
}

fn w_made_pown_f(v string, round int) string {
	cb := w_made_pown_make(v, round)
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_made_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_made_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
