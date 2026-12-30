module main

fn w_nested_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		inner := fn [v] () []string {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_nested_arrstr(round int) {
	got := w_nested_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
