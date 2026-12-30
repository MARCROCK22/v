module main

fn w_nested_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		inner := fn [v] () []int {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_nested_arrint(round int) {
	got := w_nested_arrint_f(round)
	check(got == [round, 2], 2)
}
