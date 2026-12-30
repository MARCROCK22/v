module main

fn w_after_lit_f(round int) string {
	v := 'r0'
	if round >= 0 {
		cb := fn [v] () string {
			return v
		}
		_ = cb()
	}
	check(v == 'r0', 1)
	return v
}

fn case_w_after_lit(round int) {
	got := w_after_lit_f(round)
	check(got == 'r0', 2)
}
