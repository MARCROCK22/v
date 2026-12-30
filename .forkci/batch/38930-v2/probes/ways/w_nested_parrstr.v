module main

fn w_nested_parrstr_f(v []string, round int) []string {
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

fn case_w_nested_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_nested_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
