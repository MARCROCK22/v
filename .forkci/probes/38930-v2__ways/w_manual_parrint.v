module main

@[manualfree]
fn w_manual_parrint_f(v []int, round int) []int {
	cb := fn [v] () []int {
		return v
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_manual_parrint(round int) {
	src := [round, 2]
	got := w_manual_parrint_f(src, round)
	check(got == [round, 2], 2)
}
