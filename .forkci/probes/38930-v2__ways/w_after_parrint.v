module main

fn w_after_parrint_f(v []int, round int) []int {
	if round >= 0 {
		cb := fn [v] () []int {
			return v
		}
		_ = cb()
	}
	check(v == [round, 2], 1)
	return v
}

fn case_w_after_parrint(round int) {
	src := [round, 2]
	got := w_after_parrint_f(src, round)
	check(got == [round, 2], 2)
}
