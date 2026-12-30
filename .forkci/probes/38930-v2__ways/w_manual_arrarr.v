module main

@[manualfree]
fn w_manual_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	cb := fn [v] () [][]string {
		return v
	}
	first := cb()
	check(first == [['r${round}']], 1)
	return cb()
}

fn case_w_manual_arrarr(round int) {
	got := w_manual_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
