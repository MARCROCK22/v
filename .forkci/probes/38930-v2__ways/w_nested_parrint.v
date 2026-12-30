module main

fn w_nested_parrint_f(v []int, round int) []int {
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

fn case_w_nested_parrint(round int) {
	src := [round, 2]
	got := w_nested_parrint_f(src, round)
	check(got == [round, 2], 2)
}
