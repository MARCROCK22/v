module main

fn w_nested_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		inner := fn [v] () string {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_nested_lit(round int) {
	got := w_nested_lit_f(round)
	check(got == 'r0', 2)
}
