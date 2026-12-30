module main

fn w_outer_parrint_f(v []int, round int) []int {
	mut res := []int{}
	if round >= 0 {
		cb := fn [v] () []int {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_parrint(round int) {
	src := [round, 2]
	got := w_outer_parrint_f(src, round)
	check(got == [round, 2], 2)
}
