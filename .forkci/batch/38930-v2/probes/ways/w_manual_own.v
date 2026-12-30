module main

@[manualfree]
fn w_manual_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () string {
		return v
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_manual_own(round int) {
	got := w_manual_own_f(round)
	check(got == 'r${round}', 2)
}
