module main

fn w_nested_pown_f(v string, round int) string {
	cb := fn [v] () string {
		inner := fn [v] () string {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_nested_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_nested_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
