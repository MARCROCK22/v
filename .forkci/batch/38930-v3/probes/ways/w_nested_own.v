module main

fn w_nested_own_f(round int) string {
	v := 'r${round}'.to_owned()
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

fn case_w_nested_own(round int) {
	got := w_nested_own_f(round)
	check(got == 'r${round}', 2)
}
