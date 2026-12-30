module main

fn w_nested_pdyn_f(v string, round int) string {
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

fn case_w_nested_pdyn(round int) {
	src := 'r${round}'
	got := w_nested_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
