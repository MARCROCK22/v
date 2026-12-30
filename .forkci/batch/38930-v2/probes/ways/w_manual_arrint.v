module main

@[manualfree]
fn w_manual_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		return v
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_manual_arrint(round int) {
	got := w_manual_arrint_f(round)
	check(got == [round, 2], 2)
}
