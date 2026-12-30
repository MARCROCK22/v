module main

@[manualfree]
fn w_manual_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		return v
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_manual_lit(round int) {
	got := w_manual_lit_f(round)
	check(got == 'r0', 2)
}
